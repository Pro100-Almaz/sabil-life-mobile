import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/state/auth_provider.dart';
import '../../core/state/moderation_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/moderation.dart';
import '../../data/repositories/moderation_repository.dart';
import '../auth/widgets/auth_sheet.dart';
import 'widgets/report_reason_sheet.dart';

enum ModerationAction { report, block }

bool isOwnContent(AuthState auth, ModerationTarget target) =>
    target.ownerId != null && target.ownerId == auth.user?.id;

/// Runs a "⋯" menu choice, asking the user to sign in first if needed.
///
/// [onBlocked] runs once the block is stored, e.g. to leave a page that now
/// shows blocked content.
Future<void> runModerationAction(
  ModerationAction action, {
  required BuildContext context,
  required WidgetRef ref,
  required ModerationTarget target,
  VoidCallback? onBlocked,
}) async {
  // The widget that opened the menu may disappear with the hidden content, so
  // keep what is needed to show the outcome.
  final navigator = Navigator.of(context, rootNavigator: true);
  final l10n = AppLocalizations.of(context)!;

  if (!await presentAuthSheet(context, ref) || !context.mounted) return;
  // Signing in may reveal that this is the user's own content.
  if (isOwnContent(ref.read(authProvider), target)) return;

  String? outcome;
  try {
    switch (action) {
      case ModerationAction.report:
        final reason = await showReportReasonSheet(context);
        if (reason == null || !context.mounted) return;
        final hidden = ref.read(hiddenReviewsProvider.notifier);
        await ref.read(moderationRepositoryProvider).report(target, reason);
        if (target.type == ModerationTargetType.review ||
            target.type == ModerationTargetType.tutorReview) {
          await hidden.hide(target.id);
        }
        outcome = l10n.reviewReported;
      case ModerationAction.block:
        if (!await _confirmBlock(context, l10n, target)) return;
        if (!context.mounted) return;
        await ref
            .read(blockedUsersProvider.notifier)
            .block(target.ownerId!, from: target);
        onBlocked?.call();
        outcome = l10n.userBlocked;
    }
  } on ModerationException catch (e) {
    outcome = e.message;
  }
  // A dialog, because a snackbar would be hidden behind the tutor sheet.
  if (navigator.mounted) await _showOutcome(navigator.context, outcome);
}

String blockLabel(AppLocalizations l10n, ModerationTarget target) =>
    target.ownerName == null
    ? l10n.blockProvider
    : l10n.blockUser(target.ownerName!);

Future<bool> _confirmBlock(
  BuildContext context,
  AppLocalizations l10n,
  ModerationTarget target,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(blockLabel(l10n, target)),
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
  return confirmed ?? false;
}

Future<void> _showOutcome(BuildContext context, String message) =>
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(MaterialLocalizations.of(ctx).okButtonLabel),
          ),
        ],
      ),
    );
