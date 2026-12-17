import '../../features/provider_subscriptions/followed_providers_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sabil_life/core/state/filter_provider.dart';

import '../../data/models/listing.dart';
import '../../data/models/tutor.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/auth/forgot_password_screen.dart';
import '../../features/category/category_list_screen.dart';
import '../../features/detail/listing_detail_screen.dart';
import '../../features/events/listing_events_screen.dart';
import '../../features/events/event_editor_screen.dart';
import '../../features/family/listing_client_composer_screen.dart';
import '../../features/family/my_enrollments_screen.dart';
import '../../features/family/suggestion_screen.dart';
import '../../features/family/tutor_inquiry_composer_screen.dart';
import '../../features/favorites/favorites_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/map/map_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/provider/dashboard_screen.dart';
import '../../features/provider/claim_listing_screen.dart';
import '../../features/provider/ownership_requests_screen.dart';
// import '../../features/provider/earnings_screen.dart';
import '../../features/provider/inquiries_screen.dart';
import '../../features/provider/listing_clients_screen.dart';
import '../../features/provider/listing_editor_screen.dart';
import '../../features/provider/masterclass_gate_screen.dart';
import '../../features/provider/masterclass_cv_screen.dart';
import '../../features/provider/my_listings_screen.dart';
import '../../features/provider/provider_settings_screen.dart';
import '../../features/provider/provider_shell.dart';
import '../../features/provider/tutor_gate_screen.dart';
import '../../features/provider/tutor_profile_edit_screen.dart';
import '../../features/moderation/blocked_users_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/settings/change_password_screen.dart';
import '../../features/settings/home_location_screen.dart';
import '../../features/shell/shell_screen.dart';
import '../../features/tutoring/tutoring_screen.dart';
import '../state/auth_provider.dart';
import 'router_refresh.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _familyShellKey = GlobalKey<NavigatorState>();
final _tutorShellKey = GlobalKey<NavigatorState>();
final _masterclassShellKey = GlobalKey<NavigatorState>();

/// Builds a provider shell route tree for [interface]. Each provider role gets
/// its own tree (`/provider/tutor/*`, `/provider/masterclass/*`) so the two
/// interfaces keep separate navigation state and can diverge later.
StatefulShellRoute _providerShellRoute({
  required ActiveInterface interface,
  required GlobalKey<NavigatorState> rootBranchKey,
}) {
  final base = interface.basePath;

  final dashboardBranch = StatefulShellBranch(
    navigatorKey: rootBranchKey,
    routes: [
      GoRoute(
        path: base,
        builder: (context, state) => DashboardScreen(interface: interface),
      ),
    ],
  );

  // Regular listings are claim-only. Providers can edit their approved owned
  // listings but cannot create directory listings from this section.
  final listingsBranch = StatefulShellBranch(
    routes: [
      GoRoute(
        path: '$base/listings',
        builder: (context, state) => MyListingsScreen(
          interface: interface,
          section: ProviderListingsSection.regular,
        ),
        routes: [
          GoRoute(
            path: 'claim',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => const ClaimListingScreen(),
          ),
          GoRoute(
            path: 'requests',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => const OwnershipRequestsScreen(),
          ),
          GoRoute(
            path: 'edit/:id',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => ListingEditorScreen(
              listingId: state.pathParameters['id'],
              initialListing: state.extra is Listing
                  ? state.extra as Listing
                  : null,
            ),
          ),
          GoRoute(
            path: 'clients/:id',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => ListingClientsScreen(
              listingId: state.pathParameters['id'] ?? '',
              listingTitle: state.extra is Listing
                  ? (state.extra as Listing).title
                  : null,
            ),
          ),
        ],
      ),
    ],
  );

  final masterclassesBranch = StatefulShellBranch(
    routes: [
      GoRoute(
        path: '$base/masterclasses',
        builder: (context, state) => MyListingsScreen(
          interface: interface,
          section: ProviderListingsSection.masterclasses,
        ),
        routes: [
          GoRoute(
            path: 'new',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) =>
                const ListingEditorScreen(listingId: null),
          ),
          GoRoute(
            path: 'edit/:id',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => ListingEditorScreen(
              listingId: state.pathParameters['id'],
              initialListing: state.extra is Listing
                  ? state.extra as Listing
                  : null,
            ),
          ),
        ],
      ),
    ],
  );

  // Any provider can receive inquiries for an owned listing.
  final inquiriesBranch = StatefulShellBranch(
    routes: [
      GoRoute(
        path: '$base/inquiries',
        builder: (context, state) => const InquiriesScreen(),
      ),
    ],
  );

  // final earningsBranch = StatefulShellBranch(
  //   routes: [
  //     GoRoute(
  //       path: '$base/earnings',
  //       builder: (context, state) => const EarningsScreen(),
  //     ),
  //   ],
  // );

  final settingsBranch = StatefulShellBranch(
    routes: [
      GoRoute(
        path: '$base/settings',
        builder: (context, state) =>
            ProviderSettingsScreen(interface: interface),
        routes: [
          GoRoute(
            path: 'edit-profile',
            parentNavigatorKey: _rootNavigatorKey,
            builder: (context, state) => const TutorProfileEditScreen(),
          ),
        ],
      ),
    ],
  );

  // Branch order must match the nav items in ProviderShell.
  final branches = <StatefulShellBranch>[
    dashboardBranch,
    if (interface == ActiveInterface.masterclass) listingsBranch,
    if (interface == ActiveInterface.masterclass) masterclassesBranch,
    inquiriesBranch,
    settingsBranch,
  ];

  return StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) =>
        ProviderShell(navigationShell: navigationShell, interface: interface),
    branches: branches,
  );
}

bool _isProviderArea(String location) => location.startsWith('/provider');
bool _isAuthArea(String location) =>
    location == '/login' ||
    location == '/register' ||
    location == '/forgot-password';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = RouterRefreshListenable();
  ref.listen<AuthState>(authProvider, (prev, next) => refresh.notify());
  ref.listen<ActiveInterface>(activeInterfaceProvider, (prev, next) {
    refresh.notify();
  });
  ref.onDispose(refresh.dispose);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final activeInterface = ref.read(activeInterfaceProvider);
      final location = state.matchedLocation;

      if (auth.status == AuthStatus.unknown ||
          auth.status == AuthStatus.authenticating) {
        return null;
      }

      if (_isProviderArea(location)) {
        if (!auth.isAuthenticated) return '/login';
        if (!activeInterface.isProvider) return '/';
        // Keep the location on the active interface's own tree.
        if (!location.startsWith(activeInterface.basePath)) {
          return activeInterface.basePath;
        }
      }

      if (location == '/followed-providers') {
        if (!auth.isAuthenticated) return '/login';
        if (!auth.isFamily) return '/';
      }

      if ((location == '/edit-personal-information' ||
              location == '/blocked-users') &&
          !auth.isAuthenticated) {
        return '/login';
      }

      if (auth.isAuthenticated && _isAuthArea(location)) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/edit-personal-information',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ChangePasswordScreen(),
      ),
      GoRoute(
        path: '/followed-providers',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const FollowedProvidersScreen(),
      ),
      GoRoute(
        path: '/notifications',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const NotificaionsScreen(),
      ),

      // ── Family shell ─────────────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: _familyShellKey,
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/map',
                builder: (context, state) => MapScreen(
                  focusListingId: state.uri.queryParameters['listing'],
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                builder: (context, state) => const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
                routes: [
                  GoRoute(
                    path: 'home-location',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const HomeLocationScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      GoRoute(
        path: '/category/:type',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final raw = state.pathParameters['type'] ?? '';
          final category = CategoryType.values
              .where((c) => c.name == raw)
              .firstOrNull;
          if (category == CategoryType.tutoring) {
            return const TutoringScreen();
          }
          final q = state.uri.queryParameters;
          final sort = switch (q['sort']) {
            'rating' => SortMode.rating,
            'distance' => SortMode.distance,
            'priceLow' => SortMode.priceLow,
            _ => null,
          };
          final maxDistanceKm = double.tryParse(q['maxDistanceKm'] ?? '');
          final priceMax = int.tryParse(q['priceMax'] ?? '');
          final ageGroup = q['ageGroup'];

          return CategoryListScreen(
            category: category,
            initialSort: sort,
            initialMaxDistance: maxDistanceKm,
            initialPriceMax: priceMax,
            initialAgeGroup: ageGroup,
          );
        },
      ),
      GoRoute(
        path: '/listing/:id',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) =>
            ListingDetailScreen(listingId: state.pathParameters['id'] ?? ''),
      ),
      GoRoute(
        path: '/inquiry/:listingId',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => InquiryComposerScreen(
          listingId: state.pathParameters['listingId'] ?? '',
          tutorIdHint: state.uri.queryParameters['tutor'],
        ),
      ),
      GoRoute(
        path: '/inquire/tutor/:tutorId',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => TutorInquiryComposerScreen(
          tutorId: state.pathParameters['tutorId'] ?? '',
          tutor: state.extra is Tutor ? state.extra as Tutor : null,
        ),
      ),
      GoRoute(
        path: '/my-requests',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MyRequestsScreen(),
      ),
      GoRoute(
        path: '/blocked-users',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const BlockedUsersScreen(),
      ),
      GoRoute(
        path: '/suggest',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SuggestionScreen(),
      ),
      GoRoute(
        path: '/switch-to-tutor',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const TutorGateScreen(),
      ),
      GoRoute(
        path: '/switch-to-masterclass',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MasterclassGateScreen(),
      ),
      GoRoute(
        path: '/masterclass-cv',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MasterclassCvScreen(),
      ),
      GoRoute(
        path: '/tutor-profile-edit',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const TutorProfileEditScreen(),
      ),

      GoRoute(
        path: '/listing/:id/events',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) =>
            ListingEventsScreen(listingId: state.pathParameters['id']!),
      ),
      for (final interface in [
        ActiveInterface.tutor,
        ActiveInterface.masterclass,
      ])
        GoRoute(
          path: '${interface.basePath}/events/:id',
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => ListingEventsScreen(
            listingId: state.pathParameters['id']!,
            owned: true,
          ),
          routes: [
            GoRoute(
              path: 'new',
              parentNavigatorKey: _rootNavigatorKey,
              builder: (context, state) =>
                  EventEditorScreen(listingId: state.pathParameters['id']!),
            ),
          ],
        ),

      // ── Provider shells (one tree per interface) ─────────────────────────
      _providerShellRoute(
        interface: ActiveInterface.tutor,
        rootBranchKey: _tutorShellKey,
      ),
      _providerShellRoute(
        interface: ActiveInterface.masterclass,
        rootBranchKey: _masterclassShellKey,
      ),
    ],
  );
});
