import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

/// Settings entry for the list of blocked users (family and provider shells).
class BlockedUsersTile extends StatelessWidget {
  const BlockedUsersTile({super.key});

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
    leading: const Icon(Icons.block, color: AppColors.textPrimary),
    title: Text(
      AppLocalizations.of(context)!.blockedUsers,
      style: AppTypography.body,
    ),
    trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
    onTap: () => context.push('/blocked-users'),
  );
}
