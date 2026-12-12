import 'package:flutter/material.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../core/util/legal_links.dart';

/// Required "I agree to the Terms of Use" checkbox, shown before sign-in and
/// sign-up (App Store guideline 1.2). Fails its enclosing [Form] until ticked.
class TermsConsentField extends StatelessWidget {
  const TermsConsentField({super.key, this.enabled = true});

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FormField<bool>(
      initialValue: false,
      validator: (v) => v == true ? null : l10n.termsRequired,
      builder: (field) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: enabled ? () => field.didChange(!(field.value!)) : null,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: field.value,
                  activeColor: AppColors.primary,
                  onChanged: enabled ? field.didChange : null,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.md),
                    child: Text(l10n.termsAgree, style: AppTypography.caption),
                  ),
                ),
              ],
            ),
          ),
          TextButton.icon(
            onPressed: () => openLegalLink(context, termsUri),
            icon: const Icon(Icons.open_in_new, size: 16),
            label: Text(l10n.termsOfUse),
          ),
          if (field.hasError)
            Text(
              field.errorText!,
              style: AppTypography.caption.copyWith(color: AppColors.primary),
            ),
        ],
      ),
    );
  }
}
