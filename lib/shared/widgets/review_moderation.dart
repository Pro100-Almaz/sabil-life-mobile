import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/state/moderation_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../data/models/review.dart';
import '../../data/repositories/review_repository.dart';

/// Sends a report for one review. Both review repositories match this shape.
typedef SendReviewReport =
    Future<void> Function(String reviewId, {String? reason});

/// Reason keys sent to the backend as `reason`.
enum ReportReason { spam, offensive, harassment, sexual, falseInfo, other }

/// Report + block entries for a review's "⋯" menu (non-owners only).
List<PopupMenuEntry<String>> reviewModerationMenuItems(
  AppLocalizations l10n,
  Review review,
) => [
  PopupMenuItem(
    value: 'report',
    child: Row(
      children: [
        const Icon(Icons.flag_outlined, size: 18),
        const SizedBox(width: AppSpacing.sm),
        Text(l10n.reportReview),
      ],
    ),
  ),
  if (review.authorId != null)
    PopupMenuItem(
      value: 'block',
      child: Row(
        children: [
          const Icon(Icons.block, size: 18, color: AppColors.primary),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Text(
              l10n.blockUser(review.author),
              style: const TextStyle(color: AppColors.primary),
            ),
          ),
        ],
      ),
    ),
];

/// Handles the 'report' / 'block' menu values; ignores anything else.
Future<void> handleReviewModeration(
  String value, {
  required BuildContext context,
  required WidgetRef ref,
  required Review review,
  required SendReviewReport send,
}) async {
  if (value == 'report') {
    await _report(context, ref, review, send);
  } else if (value == 'block') {
    await _block(context, ref, review, send);
  }
}

Future<void> _report(
  BuildContext context,
  WidgetRef ref,
  Review review,
  SendReviewReport send,
) async {
  final l10n = AppLocalizations.of(context)!;
  final reason = await showModalBottomSheet<ReportReason>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Text(l10n.reportReasonTitle, style: AppTypography.h3),
          ),
          for (final r in ReportReason.values)
            ListTile(
              title: Text(_reasonLabel(l10n, r), style: AppTypography.body),
              onTap: () => Navigator.of(ctx).pop(r),
            ),
        ],
      ),
    ),
  );
  if (reason == null || !context.mounted) return;
  try {
    await send(review.id, reason: reason.name);
    await ref.read(moderationProvider.notifier).hideReview(review.id);
    if (context.mounted) _snack(context, l10n.reviewReported);
  } on ReviewException catch (e) {
    if (context.mounted) _snack(context, e.message);
  }
}

Future<void> _block(
  BuildContext context,
  WidgetRef ref,
  Review review,
  SendReviewReport send,
) async {
  final l10n = AppLocalizations.of(context)!;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.blockUser(review.author)),
      content: Text(l10n.blockUserConfirm),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(
            l10n.block,
            style: const TextStyle(color: AppColors.primary),
          ),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;
  // Hide first: the block must take effect even if the network call fails.
  await ref.read(moderationProvider.notifier).blockAuthor(review.authorId!);
  if (context.mounted) _snack(context, l10n.userBlocked);
  try {
    // A block doubles as a report so the team is notified (guideline 1.2).
    await send(review.id, reason: 'blocked_user');
  } on ReviewException {
    // Already hidden locally; the report is best-effort.
  }
}

String _reasonLabel(AppLocalizations l10n, ReportReason r) => switch (r) {
  ReportReason.spam => l10n.reportReasonSpam,
  ReportReason.offensive => l10n.reportReasonOffensive,
  ReportReason.harassment => l10n.reportReasonHarassment,
  ReportReason.sexual => l10n.reportReasonSexual,
  ReportReason.falseInfo => l10n.reportReasonFalse,
  ReportReason.other => l10n.reportReasonOther,
};

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
  );
}
