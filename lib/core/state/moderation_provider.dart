import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/models/review.dart';

/// Reviews the user reported and authors they blocked. Both are hidden from
/// this device straight away (App Store guideline 1.2); the backend is told
/// through the report endpoint.
class ModerationState {
  const ModerationState({
    this.hiddenReviewIds = const {},
    this.blockedAuthorIds = const {},
  });

  final Set<String> hiddenReviewIds;
  final Set<String> blockedAuthorIds;

  bool hides(Review review) =>
      hiddenReviewIds.contains(review.id) ||
      (review.authorId != null && blockedAuthorIds.contains(review.authorId));
}

// ponytail: kept on-device only; move to a backend blocks table so blocks
// follow the account across devices.
class ModerationNotifier extends StateNotifier<ModerationState> {
  ModerationNotifier() : super(const ModerationState()) {
    unawaited(_restore());
  }

  static const _hiddenKey = 'sabil.moderation.hidden-reviews';
  static const _blockedKey = 'sabil.moderation.blocked-authors';

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    state = ModerationState(
      hiddenReviewIds: {
        ...state.hiddenReviewIds,
        ...?prefs.getStringList(_hiddenKey),
      },
      blockedAuthorIds: {
        ...state.blockedAuthorIds,
        ...?prefs.getStringList(_blockedKey),
      },
    );
  }

  Future<void> hideReview(String reviewId) async {
    state = ModerationState(
      hiddenReviewIds: {...state.hiddenReviewIds, reviewId},
      blockedAuthorIds: state.blockedAuthorIds,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_hiddenKey, state.hiddenReviewIds.toList());
  }

  Future<void> blockAuthor(String authorId) async {
    state = ModerationState(
      hiddenReviewIds: state.hiddenReviewIds,
      blockedAuthorIds: {...state.blockedAuthorIds, authorId},
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_blockedKey, state.blockedAuthorIds.toList());
  }
}

final moderationProvider =
    StateNotifierProvider<ModerationNotifier, ModerationState>(
      (ref) => ModerationNotifier(),
    );
