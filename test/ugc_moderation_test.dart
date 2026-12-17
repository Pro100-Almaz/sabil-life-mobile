import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:sabil_life/core/l10n/app_localizations.dart';
import 'package:sabil_life/core/state/auth_provider.dart';
import 'package:sabil_life/core/state/moderation_provider.dart';
import 'package:sabil_life/core/state/provider_providers.dart';
import 'package:sabil_life/core/state/provider_subscriptions_provider.dart';
import 'package:sabil_life/core/util/save_error.dart';
import 'package:sabil_life/data/mock/mock_listings.dart';
import 'package:sabil_life/data/models/provider_subscription.dart';
import 'package:sabil_life/features/detail/listing_detail_screen.dart';
import 'package:sabil_life/data/api/api_error.dart';
import 'package:sabil_life/data/api/moderation.dart';
import 'package:sabil_life/data/models/auth_user.dart';
import 'package:sabil_life/data/models/moderation.dart';
import 'package:sabil_life/data/repositories/auth_repository.dart';
import 'package:sabil_life/data/repositories/moderation_repository.dart';
import 'package:sabil_life/features/moderation/blocked_users_screen.dart';
import 'package:sabil_life/features/moderation/widgets/moderation_menu_button.dart';
import 'package:sabil_life/data/api/api_client.dart';
import 'package:sabil_life/data/api/push_notifications.dart';
import 'package:sabil_life/data/api/review.dart';
import 'package:sabil_life/data/repositories/review_repository.dart';
import 'package:sabil_life/data/models/review.dart';
import 'package:sabil_life/shared/widgets/terms_consent_field.dart';
import 'package:shared_preferences/shared_preferences.dart';

Review _review(String id, String author) => Review(
  id: id,
  rating: 1,
  text: 'text',
  authorName: author,
  authorId: author,
  createdAt: DateTime(2026),
);

class _Reject400 implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode({
      'text': ["Your review contains language that isn't allowed."],
    }),
    400,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

class _Repo implements ModerationRepository {
  List<BlockedUser> users = [];
  final reports = <String>[];
  ModerationException? error;

  @override
  Future<void> report(ModerationTarget target, ReportReason reason) async =>
      reports.add('${target.type.apiKey} ${target.id} ${reason.name}');

  @override
  Future<List<BlockedUser>> blocks() async => users;

  @override
  Future<BlockedUser> block(String userId, {ModerationTarget? from}) async {
    if (error != null) throw error!;
    final user = BlockedUser(userId: userId, name: userId);
    users = [user, ...users];
    return user;
  }

  @override
  Future<void> unblock(String userId) async =>
      users = users.where((u) => u.userId != userId).toList();
}

class _Auth extends AuthNotifier {
  _Auth(String id) : super(_NoAuthRepo(), push: _NoPush()) {
    state = AuthState.authenticated(
      user: AuthUser(
        id: id,
        email: '$id@example.com',
        fullName: id,
        role: UserRole.family,
        isVerified: true,
      ),
      token: 'token',
    );
  }

  void signOut() => state = const AuthState.unauthenticated();
}

class _NoAuthRepo extends Fake implements AuthRepository {}

class _NoFollows extends FollowedProviders {
  @override
  Future<List<FollowedProvider>> build() async => [];
}

class _NoPush extends Fake implements PushNotifications {}

List<Override> _overrides(_Repo repo, [_Auth? auth]) => [
  authProvider.overrideWith((_) => auth ?? _Auth('me')),
  moderationRepositoryProvider.overrideWithValue(repo),
];

ProviderContainer _container(_Repo repo, {_Auth? auth}) {
  final container = ProviderContainer(overrides: _overrides(repo, auth));
  addTearDown(container.dispose);
  return container;
}

Future<void> _pump(WidgetTester tester, _Repo repo, Widget home) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: _overrides(repo),
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('offensive-word 400 surfaces as a readable ReviewException', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    apiClient.dio.httpClientAdapter = _Reject400();
    await expectLater(
      HttpReviewRepository().create(listingId: 'l', rating: 1, text: 'bad'),
      throwsA(
        isA<ReviewException>().having(
          (e) => e.message,
          'message',
          "Your review contains language that isn't allowed.",
        ),
      ),
    );
  });

  test('reported reviews stay hidden after an app restart', () async {
    SharedPreferences.setMockInitialValues({});
    final container = _container(_Repo());
    await container.read(hiddenReviewsProvider.notifier).hide('r1');
    final fresh = _container(_Repo());
    fresh.read(moderationProvider);
    await Future<void>.delayed(Duration.zero);
    expect(fresh.read(moderationProvider).hides(_review('r1', 'a')), isTrue);
    expect(fresh.read(moderationProvider).hides(_review('r2', 'a')), isFalse);
  });

  test('blocks belong to the account and clear on logout', () async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo();
    final auth = _Auth('me');
    final container = _container(repo, auth: auth);
    await container.read(blockedUsersProvider.future);
    final notifier = container.read(blockedUsersProvider.notifier);

    await notifier.block('troll');
    expect(
      container.read(moderationProvider).hides(_review('r', 'troll')),
      isTrue,
    );
    await notifier.unblock('troll');
    expect(container.read(blockedUserIdsProvider), isEmpty);

    await notifier.block('troll');
    auth.signOut();
    expect(await container.read(blockedUsersProvider.future), isEmpty);
  });

  test('a failed block hides nothing', () async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo()..error = const ModerationException('offline');
    final container = _container(repo);
    await container.read(blockedUsersProvider.future);
    await expectLater(
      container.read(blockedUsersProvider.notifier).block('troll'),
      throwsA(isA<ModerationException>()),
    );
    expect(container.read(blockedUserIdsProvider), isEmpty);
  });

  test('blocks stored on the device move to the server once', () async {
    const key = 'sabil.moderation.blocked-authors';
    SharedPreferences.setMockInitialValues({
      key: ['old'],
    });
    final offline = _Repo()..error = const ModerationException('offline');
    await _container(offline).read(blockedUsersProvider.future);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList(key), ['old']); // kept for a retry

    final container = _container(_Repo());
    await container.read(blockedUsersProvider.future);
    expect(container.read(blockedUserIdsProvider), {'old'});
    expect(prefs.getStringList(key), isNull);
  });

  test('moderation requests match the backend contract', () async {
    final sent = <(String, String, Object?)>[];
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            sent.add((request.method, request.path, request.data));
            final page = request.queryParameters['page'];
            handler.resolve(
              Response(
                requestOptions: request,
                statusCode: 200,
                data: request.method == 'GET'
                    ? {
                        'next': page == 1 ? 'next' : null,
                        'results': [
                          {'user_id': 'u$page', 'name': 'N'},
                        ],
                      }
                    : {'user_id': 'u', 'name': 'N'},
              ),
            );
          },
        ),
      );
    final repo = HttpModerationRepository(dio: dio);
    const listing = ModerationTarget(
      type: ModerationTargetType.listing,
      id: 'l',
    );
    await repo.report(listing, ReportReason.falseInfo);
    await repo.report(
      const ModerationTarget(type: ModerationTargetType.tutorReview, id: 'r'),
      ReportReason.spam,
    );
    await repo.block('u', from: listing);
    await repo.unblock('u');
    expect(sent.map((r) => '${r.$1} ${r.$2} ${r.$3}'), [
      'POST /reports/ {target_type: listing, target_id: l, reason: falseInfo}',
      'POST /tutor-reviews/r/report/ {reason: spam}',
      'POST /blocks/ {user_id: u, target_type: listing, target_id: l}',
      'DELETE /blocks/u/ null',
    ]);
    expect((await repo.blocks()).map((u) => u.userId), ['u1', 'u2']);
  });

  testWidgets('menu reports a listing, then blocks its owner', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo();
    var left = false;
    await _pump(
      tester,
      repo,
      Scaffold(
        body: ModerationMenuButton(
          target: const ModerationTarget(
            type: ModerationTargetType.listing,
            id: 'l',
            ownerId: 'owner',
          ),
          onBlocked: () => left = true,
        ),
      ),
    );
    await tester.tap(find.byType(ModerationMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Report listing'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle();
    expect(repo.reports, ['listing l spam']);
    expect(find.textContaining('24 hours'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(ModerationMenuButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Block provider'));
    await tester.pumpAndSettle();
    expect(repo.users, isEmpty); // nothing until confirmed
    await tester.tap(find.text('Block'));
    await tester.pumpAndSettle();
    expect(repo.users.single.userId, 'owner');
    expect(left, isTrue);
  });

  testWidgets('blocking on the listing page leaves the page', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo();
    final listing = mockListings.first.copyWith(ownerId: () => 'owner');
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: TextButton(
              onPressed: () => context.push('/listing'),
              child: const Text('open'),
            ),
          ),
        ),
        GoRoute(
          path: '/listing',
          builder: (_, _) => ListingDetailScreen(listingId: listing.id),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ..._overrides(repo),
          catalogDetailProvider.overrideWith((_, _) async => listing),
          listingReviewsProvider.overrideWith((_, _) async => []),
          followedProvidersProvider.overrideWith(_NoFollows.new),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final menu = find.byType(ModerationMenuButton).first;
    final back = tester.getRect(find.byIcon(Icons.arrow_back));
    final more = tester.getRect(find.byIcon(Icons.more_vert).first);
    expect(more.center.dy, back.center.dy);
    expect(tester.getSize(menu), const Size(40, 40));

    await tester.tap(menu);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Block provider'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Block'));
    await tester.pumpAndSettle();
    expect(find.text('OK'), findsOneWidget);
    expect(find.byType(ListingDetailScreen), findsNothing);
    expect(repo.users.single.userId, 'owner');
  });

  testWidgets('menu: none on own content, no block without an owner', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await _pump(
      tester,
      _Repo(),
      const Scaffold(
        body: Column(
          children: [
            ModerationMenuButton(
              target: ModerationTarget(
                type: ModerationTargetType.listing,
                id: 'mine',
                ownerId: 'me',
              ),
            ),
            ModerationMenuButton(
              target: ModerationTarget(
                type: ModerationTargetType.listing,
                id: 'unowned',
              ),
            ),
          ],
        ),
      ),
    );
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    expect(find.text('Report listing'), findsOneWidget);
    expect(find.text('Block provider'), findsNothing);
  });

  testWidgets('blocked users can be unblocked from settings', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo()
      ..users = [const BlockedUser(userId: 'troll', name: 'Troll')];
    await _pump(tester, repo, const BlockedUsersScreen());
    expect(find.text('Troll'), findsOneWidget);
    await tester.tap(find.text('Unblock'));
    await tester.pumpAndSettle();
    expect(find.text('Troll'), findsNothing);
    expect(repo.users, isEmpty);
  });

  test('form errors name the refused field, even when nested', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    const refused = "This text contains language that isn't allowed.";
    String message(Object data, [int status = 400]) {
      final request = RequestOptions();
      return saveErrorMessage(
        l10n,
        apiFormError(
          DioException(
            requestOptions: request,
            response: Response(
              requestOptions: request,
              statusCode: status,
              data: data,
            ),
          ),
        ),
      );
    }

    expect(
      message({
        'description': [refused],
      }),
      'Description: $refused',
    );
    expect(
      message({
        'contacts': [
          <String, dynamic>{},
          {
            'label': [refused],
          },
        ],
      }),
      'Contacts: $refused',
    );
    expect(message({'detail': 'Denied'}, 403), 'Denied');
  });

  testWidgets('sign-in form is invalid until the terms are accepted', (
    tester,
  ) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Form(key: formKey, child: const TermsConsentField()),
        ),
      ),
    );

    expect(formKey.currentState!.validate(), isFalse);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(formKey.currentState!.validate(), isTrue);
  });
}
