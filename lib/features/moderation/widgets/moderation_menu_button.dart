import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/state/auth_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/moderation.dart';
import '../moderation_actions.dart';

/// "⋯" menu to report content or block its author. Renders nothing for the
/// user's own content. Signed-out users see it and sign in when they use it.
class ModerationMenuButton extends ConsumerWidget {
  const ModerationMenuButton({
    super.key,
    required this.target,
    this.canBlock = true,
    this.onBlocked,
    this.child,
  });

  final ModerationTarget target;
  final bool canBlock;
  final VoidCallback? onBlocked;

  /// Replaces the default icon.
  final Widget? child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (isOwnContent(ref.watch(authProvider), target)) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context)!;
    return PopupMenuButton<ModerationAction>(
      tooltip: l10n.moreActions,
      padding: EdgeInsets.zero,
      icon: child == null
          ? const Icon(
              Icons.more_vert,
              size: 20,
              color: AppColors.textSecondary,
            )
          : null,
      onSelected: (action) => runModerationAction(
        action,
        context: context,
        ref: ref,
        target: target,
        onBlocked: onBlocked,
      ),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: ModerationAction.report,
          child: _MenuRow(
            icon: Icons.flag_outlined,
            label: switch (target.type) {
              ModerationTargetType.listing => l10n.reportListing,
              ModerationTargetType.event => l10n.reportEvent,
              ModerationTargetType.tutorProfile => l10n.reportProfile,
              ModerationTargetType.review ||
              ModerationTargetType.tutorReview => l10n.reportReview,
            },
          ),
        ),
        if (canBlock && target.ownerId != null)
          PopupMenuItem(
            value: ModerationAction.block,
            child: _MenuRow(
              icon: Icons.block,
              label: blockLabel(l10n, target),
              color: AppColors.primary,
            ),
          ),
      ],
      child: child,
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 18, color: color),
      const SizedBox(width: AppSpacing.sm),
      Flexible(
        child: Text(label, style: TextStyle(color: color)),
      ),
    ],
  );
}
