import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/api/moderation.dart';
import '../../data/models/moderation.dart';
import '../../data/models/review.dart';
import '../../data/repositories/moderation_repository.dart';
import 'auth_provider.dart';
import 'event_providers.dart';
import 'provider_providers.dart';
import 'provider_subscriptions_provider.dart';

final moderationRepositoryProvider = Provider<ModerationRepository>(
  (ref) => HttpModerationRepository(),
);

/// What must not be shown right now (App Store guideline 1.2).
class ModerationState {
  const ModerationState({
    this.hiddenReviewIds = const {},
    this.blockedUserIds = const {},
  });

  final Set<String> hiddenReviewIds;
  final Set<String> blockedUserIds;

  bool hides(Review review) =>
      hiddenReviewIds.contains(review.id) ||
      blockedUserIds.contains(review.authorId);
}

final moderationProvider = Provider<ModerationState>(
  (ref) => ModerationState(
    hiddenReviewIds: ref.watch(hiddenReviewsProvider),
    blockedUserIds: ref.watch(blockedUserIdsProvider),
  ),
);

// ── Reported reviews ─────────────────────────────────────────────────────────

/// Ids of reviews reported on this device; hidden straight away.
final hiddenReviewsProvider = StateNotifierProvider<HiddenReviews, Set<String>>(
  (ref) => HiddenReviews(),
);

class HiddenReviews extends StateNotifier<Set<String>> {
  HiddenReviews() : super(const {}) {
    unawaited(_restore());
  }

  static const _key = 'sabil.moderation.hidden-reviews';

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) state = {...state, ...?prefs.getStringList(_key)};
  }

  Future<void> hide(String reviewId) async {
    state = {...state, reviewId};
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, state.toList());
  }
}

// ── Blocked users ────────────────────────────────────────────────────────────

/// The signed-in account's blocks. The server filters blocked users' content;
/// this list drives the settings screen and tells the app when to refetch.
final blockedUsersProvider =
    AsyncNotifierProvider<BlockedUsers, List<BlockedUser>>(BlockedUsers.new);

final blockedUserIdsProvider = Provider<Set<String>>(
  (ref) => {
    for (final user in ref.watch(blockedUsersProvider).valueOrNull ?? const [])
      user.userId,
  },
);

class BlockedUsers extends AsyncNotifier<List<BlockedUser>> {
  /// Blocks made by app versions that only stored them on the device.
  static const _legacyKey = 'sabil.moderation.blocked-authors';

  ModerationRepository get _repo => ref.read(moderationRepositoryProvider);
  String? get _accountId => ref.read(authProvider).user?.id;

  @override
  Future<List<BlockedUser>> build() async {
    if (ref.watch(authProvider.select((s) => s.user?.id)) == null) {
      return const [];
    }
    await _uploadLegacyBlocks();
    return _repo.blocks();
  }

  Future<void> _uploadLegacyBlocks() async {
    final prefs = await SharedPreferences.getInstance();
    final legacy = prefs.getStringList(_legacyKey);
    if (legacy == null) return;
    final remaining = <String>[];
    for (final id in legacy) {
      try {
        await _repo.block(id);
      } on ModerationException catch (e) {
        if (!e.rejected) remaining.add(id); // offline: retry next time
      }
    }
    remaining.isEmpty
        ? await prefs.remove(_legacyKey)
        : await prefs.setStringList(_legacyKey, remaining);
  }

  /// Throws [ModerationException] if the server didn't store the block.
  Future<void> block(String userId, {ModerationTarget? from}) async {
    final account = _accountId;
    final blocked = await _repo.block(userId, from: from);
    if (_accountId != account) return;
    _patch((users) => [blocked, ...users.where((u) => u.userId != userId)]);
    // The server also unfollows them.
    ref.invalidate(followedProvidersProvider);
  }

  Future<void> unblock(String userId) async {
    final account = _accountId;
    await _repo.unblock(userId);
    if (_accountId != account) return;
    _patch((users) => users.where((u) => u.userId != userId).toList());
  }

  void _patch(List<BlockedUser> Function(List<BlockedUser>) apply) {
    final current = state.valueOrNull;
    if (current == null || state.isLoading) {
      ref.invalidateSelf();
    } else {
      state = AsyncData(List.unmodifiable(apply(current)));
    }
  }
}

/// Refetches everything the server filters by blocks. Data already on screen
/// stays until the new response arrives.
void refreshModeratedContent(WidgetRef ref) {
  ref.invalidate(catalogListingsProvider);
  ref.invalidate(allCatalogListingsProvider);
  ref.invalidate(catalogDetailProvider);
  ref.invalidate(catalogCategoriesProvider);
  ref.invalidate(tutorListProvider);
  ref.invalidate(listingReviewsProvider);
  ref.invalidate(tutorReviewsProvider);
  ref.invalidate(listingEventsProvider);
}
