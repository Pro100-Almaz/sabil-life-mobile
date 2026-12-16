import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/state/moderation_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../shared/widgets/app_refresh_indicator.dart';
import 'widgets/unblock_button.dart';

class BlockedUsersScreen extends ConsumerWidget {
  const BlockedUsersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.blockedUsers)),
      body: AppRefreshIndicator(
        onRefresh: () => ref.refresh(blockedUsersProvider.future),
        child: ref
            .watch(blockedUsersProvider)
            .when(
              loading: () => const RefreshableMessage(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (_, _) => RefreshableMessage(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l10n.genericLoadError),
                    TextButton(
                      onPressed: () => ref.invalidate(blockedUsersProvider),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
              data: (users) => users.isEmpty
                  ? RefreshableMessage(child: Text(l10n.noBlockedUsers))
                  : ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: users.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) => ListTile(
                        key: ValueKey(users[index].userId),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                        ),
                        leading: const Icon(Icons.person_off_outlined),
                        title: Text(
                          users[index].name,
                          style: AppTypography.body,
                        ),
                        trailing: UnblockButton(userId: users[index].userId),
                      ),
                    ),
            ),
      ),
    );
  }
}
