import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/moderation.dart';

/// Asks why the user is reporting something. Null if dismissed.
Future<ReportReason?> showReportReasonSheet(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showModalBottomSheet<ReportReason>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppRadius.sheet),
      ),
    ),
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(l10n.reportReasonTitle, style: AppTypography.h3),
            ),
            for (final reason in ReportReason.values)
              ListTile(
                title: Text(_label(l10n, reason), style: AppTypography.body),
                onTap: () => Navigator.of(ctx).pop(reason),
              ),
          ],
        ),
      ),
    ),
  );
}

String _label(AppLocalizations l10n, ReportReason reason) => switch (reason) {
  ReportReason.spam => l10n.reportReasonSpam,
  ReportReason.offensive => l10n.reportReasonOffensive,
  ReportReason.harassment => l10n.reportReasonHarassment,
  ReportReason.sexual => l10n.reportReasonSexual,
  ReportReason.falseInfo => l10n.reportReasonFalse,
  ReportReason.other => l10n.reportReasonOther,
};
