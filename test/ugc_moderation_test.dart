import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sabil_life/core/l10n/app_localizations.dart';
import 'package:sabil_life/core/state/moderation_provider.dart';
import 'package:sabil_life/data/api/api_client.dart';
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

  test(
    'reported reviews and blocked authors are hidden and persisted',
    () async {
      SharedPreferences.setMockInitialValues({});
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(moderationProvider.notifier);

      await notifier.hideReview('r1');
      await notifier.blockAuthor('troll');

      final state = container.read(moderationProvider);
      expect(state.hides(_review('r1', 'aisha')), isTrue);
      expect(state.hides(_review('r2', 'troll')), isTrue);
      expect(state.hides(_review('r3', 'aisha')), isFalse);

      // Survives an app restart.
      final fresh = ProviderContainer();
      addTearDown(fresh.dispose);
      fresh.read(moderationProvider);
      await Future<void>.delayed(Duration.zero);
      expect(
        fresh.read(moderationProvider).hides(_review('r9', 'troll')),
        isTrue,
      );
    },
  );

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
