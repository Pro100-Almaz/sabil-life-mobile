import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/state/filter_provider.dart';
import '../../../core/state/provider_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/util/save_error.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/util/linkedin.dart';
import '../../../core/util/tutor_label.dart';
import '../../../data/api/api_config.dart';
import '../../../data/models/city.dart';
import '../../../data/models/provider_profile.dart';
import '../../../data/models/tutor.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/city_autocomplete_field.dart';

const _tutorLanguages = [
  'EN',
  'AR',
  'RU',
  'FR',
  'ES',
  'DE',
  'ZH',
  'HI',
  'UR',
  'KK',
];

class TutorProfileForm extends ConsumerStatefulWidget {
  const TutorProfileForm({
    super.key,
    required this.userId,
    required this.headerMessage,
    this.existingProfile,
    this.submitLabel,
    this.showGoBackButton = true,
    this.popOnSave = false,
  });

  final String userId;
  final String headerMessage;
  final ProviderProfile? existingProfile;
  final String? submitLabel;
  final bool showGoBackButton;

  /// When true, pop back to the previous screen after a successful save
  /// instead of staying on the form.
  final bool popOnSave;

  @override
  ConsumerState<TutorProfileForm> createState() => _TutorProfileFormState();
}

class _TutorProfileFormState extends ConsumerState<TutorProfileForm> {
  late final TextEditingController _displayNameCtrl;
  late final TextEditingController _bioCtrl;
  late final TextEditingController _rateCtrl;
  late final TextEditingController _availabilityCtrl;
  late final TextEditingController _credentialsCtrl;
  late final TextEditingController _linkedinCtrl;
  late final TextEditingController _yearsCtrl;
  late final TextEditingController _customSubjectCtrl;

  Set<String> _selectedSubjects = {};
  final Set<String> _customSubjects = {};
  Set<TutorFormat> _selectedFormats = {};
  Set<String> _selectedAgeGroups = {};
  Set<String> _selectedLanguages = {};
  bool _trialAvailable = false;
  bool _showOtherSubjectField = false;

  /// Selected city — only a value chosen from the list ever reaches the backend.
  City? _selectedCity;
  String _initialCityValue = '';

  String _avatarUrl = '';
  File? _pickedAvatarFile;

  bool _saving = false;
  bool _showErrors = false;
  bool _profilePaused = false;
  bool _changingProfileStatus = false;

  /// Rebuild so inline errors clear as the user fills required fields.
  void _onRequiredChanged() {
    if (_showErrors) setState(() {});
  }

  /// City is required unless the tutor teaches online-only: if no format is
  /// chosen, or any selected format is in-person (anything but online), a city
  /// is needed. Only `{online}` makes it optional.
  bool get _cityRequired {
    final onlineOnly =
        _selectedFormats.length == 1 &&
        _selectedFormats.contains(TutorFormat.online);
    return !onlineOnly;
  }

  @override
  void initState() {
    super.initState();
    _displayNameCtrl = TextEditingController();
    _bioCtrl = TextEditingController();
    _rateCtrl = TextEditingController();
    _availabilityCtrl = TextEditingController();
    _credentialsCtrl = TextEditingController();
    _linkedinCtrl = TextEditingController();
    _yearsCtrl = TextEditingController();
    _customSubjectCtrl = TextEditingController();
    _rateCtrl.addListener(_onRequiredChanged);
    _yearsCtrl.addListener(_onRequiredChanged);
    _linkedinCtrl.addListener(_onRequiredChanged);

    final p = widget.existingProfile;
    if (p != null) {
      _profilePaused = p.status == ProviderProfileState.paused;
      _prefill(p);
    }
  }

  void _prefill(ProviderProfile p) {
    _displayNameCtrl.text = p.displayName;
    _bioCtrl.text = p.bio;
    _rateCtrl.text = p.hourlyRateQar != null ? '${p.hourlyRateQar}' : '';
    _availabilityCtrl.text = p.availability;
    _credentialsCtrl.text = p.credentials;
    _linkedinCtrl.text = p.linkedinUrl;
    _yearsCtrl.text = p.yearsExperience > 0 ? '${p.yearsExperience}' : '';
    _trialAvailable = p.trialAvailable;
    _avatarUrl = p.avatarUrl;
    _selectedSubjects = p.subjects.toSet();
    _selectedFormats = p.formats
        .map(_formatFromBackend)
        .whereType<TutorFormat>()
        .toSet();
    _selectedAgeGroups = p.ageGroups.toSet();
    _selectedLanguages = p.languages.toSet();
    _initialCityValue = p.city;
  }

  @override
  void dispose() {
    _displayNameCtrl.dispose();
    _bioCtrl.dispose();
    _rateCtrl.dispose();
    _availabilityCtrl.dispose();
    _credentialsCtrl.dispose();
    _linkedinCtrl.dispose();
    _yearsCtrl.dispose();
    _customSubjectCtrl.dispose();
    super.dispose();
  }

  static TutorFormat? _formatFromBackend(String raw) =>
      switch (raw.toUpperCase()) {
        'ONE_ON_ONE' => TutorFormat.oneOnOne,
        'SMALL_GROUP' => TutorFormat.smallGroup,
        'AT_CENTRE' => TutorFormat.atCentre,
        'ONLINE' => TutorFormat.online,
        _ => null,
      };

  static String _formatToBackend(TutorFormat f) => switch (f) {
    TutorFormat.oneOnOne => 'ONE_ON_ONE',
    TutorFormat.smallGroup => 'SMALL_GROUP',
    TutorFormat.atCentre => 'AT_CENTRE',
    TutorFormat.online => 'ONLINE',
  };

  void _addCustomSubject() {
    final text = _customSubjectCtrl.text.trim().toUpperCase();
    if (text.isEmpty) return;
    setState(() {
      _customSubjects.add(text);
      _selectedSubjects.add(text);
      _customSubjectCtrl.clear();
    });
  }

  Future<void> _pickAvatar() async {
    final l10n = AppLocalizations.of(context)!;
    const removeAction = 'remove';
    final result = await showModalBottomSheet<Object>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.photoFromGallery),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(l10n.photoFromCamera),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            if (_pickedAvatarFile != null || _avatarUrl.isNotEmpty)
              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                  color: AppColors.primary,
                ),
                title: Text(
                  l10n.removePhoto,
                  style: const TextStyle(color: AppColors.primary),
                ),
                onTap: () => Navigator.pop(context, removeAction),
              ),
          ],
        ),
      ),
    );

    if (!mounted || result == null) return;

    if (result == removeAction) {
      setState(() {
        _pickedAvatarFile = null;
        _avatarUrl = '';
      });
      return;
    }

    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: result as ImageSource,
      maxWidth: 512,
    );
    if (picked != null && mounted) {
      setState(() {
        _pickedAvatarFile = File(picked.path);
      });
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;

    if (_selectedSubjects.isEmpty ||
        _selectedFormats.isEmpty ||
        _selectedAgeGroups.isEmpty ||
        _rateCtrl.text.trim().isEmpty ||
        _yearsCtrl.text.trim().isEmpty ||
        _selectedLanguages.isEmpty ||
        !isValidOptionalLinkedInUrl(_linkedinCtrl.text) ||
        (_cityRequired && _selectedCity == null)) {
      setState(() => _showErrors = true);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.fillRequiredFields)));
      return;
    }

    setState(() => _saving = true);
    try {
      final repo = ref.read(providerRepositoryProvider);

      var avatarUrl = _avatarUrl;
      var isUpdate = widget.existingProfile != null;
      if (_pickedAvatarFile != null) {
        avatarUrl = await repo.uploadAvatar(_pickedAvatarFile!.path);
        if (avatarUrl.isNotEmpty) {
          isUpdate = true;
        }
      }

      final method = isUpdate ? repo.updateTutorDetail : repo.createTutorDetail;
      await method(
        displayName: _displayNameCtrl.text.trim(),
        bio: _bioCtrl.text.trim(),
        subjects: _selectedSubjects.toList(),
        hourlyRateQar: int.tryParse(_rateCtrl.text.trim()),
        availability: _availabilityCtrl.text.trim(),
        formats: _selectedFormats.map(_formatToBackend).toList(),
        ageGroups: _selectedAgeGroups.toList(),
        languages: _selectedLanguages.toList(),
        yearsExperience: int.tryParse(_yearsCtrl.text.trim()) ?? 0,
        credentials: _credentialsCtrl.text.trim(),
        linkedinUrl: _linkedinCtrl.text.trim(),
        avatarUrl: avatarUrl,
        trialAvailable: _trialAvailable,
        city: _selectedCity?.backendValue ?? '',
      );

      ref.invalidate(tutorDetailForUserProvider(widget.userId));
      // Saving tutor-detail auto-creates/updates the verification server-side.
      ref.invalidate(myVerificationsProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.providerProfileSaved)));
      if (widget.popOnSave && context.canPop()) context.pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(saveErrorMessage(l10n, e))));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _changeTutorStatus() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _changingProfileStatus = true);
    final nextStatus = _profilePaused
        ? ProviderProfileState.active
        : ProviderProfileState.paused;
    try {
      final repo = ref.read(providerRepositoryProvider);
      await repo.updateTutorDetail(status: nextStatus);
      if (!mounted) return;

      setState(
        () => _profilePaused = nextStatus == ProviderProfileState.paused,
      );
      ref.invalidate(tutorDetailForUserProvider(widget.userId));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _profilePaused ? l10n.profilePaused : l10n.profileActivated,
          ),
        ),
      );
      if (widget.popOnSave && context.canPop()) context.pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(saveErrorMessage(l10n, e))));
    } finally {
      if (mounted) setState(() => _changingProfileStatus = false);
    }
  }

  Future<bool> _showStatusChangeWarning({required bool activate}) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(activate ? l10n.activateAlert : l10n.pauseAlert),
        content: Text(activate ? l10n.activateAlertLong : l10n.pauseAlertLong),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(activate ? l10n.activateProfile : l10n.pauseProfile),
          ),
        ],
      ),
    );

    return confirmed ?? false;
  }

  /// Section header for a chip group; turns coral when the group is required
  /// but empty after a failed submit.
  Widget _sectionLabel(String text, {required bool hasError}) {
    return Text(
      text,
      style: AppTypography.caption.copyWith(
        color: hasError ? AppColors.primary : null,
      ),
    );
  }

  /// Inline "Required" message shown under an unfilled mandatory chip group.
  Widget _requiredError({required bool hasError}) {
    if (!hasError) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Text(
        l10n.fieldRequired,
        style: AppTypography.small.copyWith(color: AppColors.primary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final asyncSubjects = ref.watch(availableSubjectsProvider);

    final subjectsError = _showErrors && _selectedSubjects.isEmpty;
    final formatsError = _showErrors && _selectedFormats.isEmpty;
    final ageGroupsError = _showErrors && _selectedAgeGroups.isEmpty;
    final languagesError = _showErrors && _selectedLanguages.isEmpty;

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      children: [
        const SizedBox(height: AppSpacing.lg),
        Text(widget.headerMessage, style: AppTypography.body),
        const SizedBox(height: AppSpacing.lg),

        // Avatar
        Text(l10n.profileAvatar, style: AppTypography.caption),
        const SizedBox(height: AppSpacing.sm),
        Center(
          child: GestureDetector(
            onTap: _pickAvatar,
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.surfaceAlt,
                  backgroundImage: _pickedAvatarFile != null
                      ? FileImage(_pickedAvatarFile!)
                      : (_avatarUrl.isNotEmpty
                            ? NetworkImage(resolveMediaUrl(_avatarUrl))
                                  as ImageProvider
                            : null),
                  child: (_pickedAvatarFile == null && _avatarUrl.isEmpty)
                      ? const Icon(
                          Icons.person_outline,
                          size: 40,
                          color: AppColors.textTertiary,
                        )
                      : null,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: AppColors.textPrimary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size: 16,
                      color: AppColors.surface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Subjects
        _sectionLabel(l10n.subjects, hasError: subjectsError),
        const SizedBox(height: AppSpacing.xs),
        asyncSubjects.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primary,
              ),
            ),
          ),
          error: (_, _) =>
              Text(l10n.genericLoadError, style: AppTypography.small),
          data: (backendSubjects) {
            final allSubjects = <String>{
              ...backendSubjects,
              ..._customSubjects,
            };
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final subject in allSubjects)
                      _ToggleChip(
                        label: subjectLabel(subject, l10n),
                        selected: _selectedSubjects.contains(subject),
                        onTap: () => setState(() {
                          if (!_selectedSubjects.remove(subject)) {
                            _selectedSubjects.add(subject);
                          }
                        }),
                      ),
                    _ToggleChip(
                      label: l10n.other,
                      selected: _showOtherSubjectField,
                      onTap: () => setState(() {
                        _showOtherSubjectField = !_showOtherSubjectField;
                      }),
                    ),
                  ],
                ),
                if (_showOtherSubjectField) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _customSubjectCtrl,
                          style: AppTypography.body,
                          decoration: InputDecoration(
                            hintText: l10n.addCustomSubject,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadius.card,
                              ),
                              borderSide: const BorderSide(
                                color: AppColors.border,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppRadius.card,
                              ),
                              borderSide: const BorderSide(
                                color: AppColors.border,
                              ),
                            ),
                          ),
                          onSubmitted: (_) => _addCustomSubject(),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      IconButton(
                        onPressed: _addCustomSubject,
                        icon: const Icon(Icons.add_circle_outline),
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ],
              ],
            );
          },
        ),
        _requiredError(hasError: subjectsError),
        const SizedBox(height: AppSpacing.lg),

        // Formats
        _sectionLabel(l10n.profileFormats, hasError: formatsError),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final format in TutorFormat.values)
              _ToggleChip(
                label: format.label(l10n),
                selected: _selectedFormats.contains(format),
                onTap: () => setState(() {
                  if (!_selectedFormats.remove(format)) {
                    _selectedFormats.add(format);
                  }
                }),
              ),
          ],
        ),
        _requiredError(hasError: formatsError),
        const SizedBox(height: AppSpacing.lg),

        // Age groups
        _sectionLabel(l10n.profileAgeGroups, hasError: ageGroupsError),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final age in kAgeGroups)
              _ToggleChip(
                label: age,
                selected: _selectedAgeGroups.contains(age),
                onTap: () => setState(() {
                  if (!_selectedAgeGroups.remove(age)) {
                    _selectedAgeGroups.add(age);
                  }
                }),
              ),
          ],
        ),
        _requiredError(hasError: ageGroupsError),
        const SizedBox(height: AppSpacing.lg),

        // Price per hour
        _Field(
          label: l10n.hourlyRate,
          controller: _rateCtrl,
          keyboardType: TextInputType.number,
          errorText: _showErrors && _rateCtrl.text.trim().isEmpty
              ? l10n.fieldRequired
              : null,
        ),
        const SizedBox(height: AppSpacing.md),

        // Years experience
        _Field(
          label: l10n.profileYearsExperience,
          controller: _yearsCtrl,
          keyboardType: TextInputType.number,
          errorText: _showErrors && _yearsCtrl.text.trim().isEmpty
              ? l10n.fieldRequired
              : null,
        ),
        const SizedBox(height: AppSpacing.lg),

        // City
        CityAutocompleteField(
          initialBackendValue: _initialCityValue,
          onChanged: (city) => setState(() => _selectedCity = city),
          errorText: _showErrors && _cityRequired && _selectedCity == null
              ? l10n.fieldRequired
              : null,
        ),
        const SizedBox(height: AppSpacing.lg),

        // Languages
        _sectionLabel(l10n.profileLanguages, hasError: languagesError),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final lang in _tutorLanguages)
              _ToggleChip(
                label: lang,
                selected: _selectedLanguages.contains(lang),
                onTap: () => setState(() {
                  if (!_selectedLanguages.remove(lang)) {
                    _selectedLanguages.add(lang);
                  }
                }),
              ),
          ],
        ),
        _requiredError(hasError: languagesError),
        const SizedBox(height: AppSpacing.lg),

        // Credentials
        _Field(
          label: l10n.profileCredentials,
          controller: _credentialsCtrl,
          hintText: l10n.credentialsHint,
        ),
        const SizedBox(height: AppSpacing.md),

        // LinkedIn profile
        _Field(
          label: l10n.linkedinUrl,
          controller: _linkedinCtrl,
          hintText: l10n.linkedinUrlOptional,
          keyboardType: TextInputType.url,
          errorText:
              _showErrors && !isValidOptionalLinkedInUrl(_linkedinCtrl.text)
              ? l10n.invalidLinkedinUrl
              : null,
        ),
        const SizedBox(height: AppSpacing.md),

        // Bio
        _Field(
          label: l10n.bio,
          controller: _bioCtrl,
          maxLines: 3,
          maxLength: 600,
        ),
        const SizedBox(height: AppSpacing.md),

        // Trial available toggle
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.profileTrialAvailable,
                style: AppTypography.body,
              ),
            ),
            Switch.adaptive(
              value: _trialAvailable,
              activeTrackColor: AppColors.primary,
              onChanged: (v) => setState(() => _trialAvailable = v),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),

        // Submit
        _saving
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : AppButton(
                label: widget.submitLabel ?? l10n.submitForReview,
                expanded: true,
                onPressed: _submit,
              ),
        if (widget.showGoBackButton) ...[
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: l10n.goBack,
            expanded: true,
            variant: AppButtonVariant.outlined,
            onPressed: () => context.canPop() ? context.pop() : context.go('/'),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        // Pausing/Activating the profile
        if (widget.existingProfile != null) ...[
          AppButton(
            label: _profilePaused ? l10n.activateProfile : l10n.pauseProfile,
            variant: AppButtonVariant.outlined,
            expanded: true,
            onPressed: () async {
              if (_changingProfileStatus) return;
              final confirmed = await _showStatusChangeWarning(
                activate: _profilePaused,
              );
              if (!confirmed) return;
              await _changeTutorStatus();
            },
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        const SizedBox(height: 40),
      ],
    );
  }
}

class _ToggleChip extends StatelessWidget {
  const _ToggleChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs + 2,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.surfaceAlt : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.chip),
          border: Border.all(
            color: selected ? AppColors.textPrimary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              const Icon(Icons.check, size: 14),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(label, style: AppTypography.small),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.controller,
    this.maxLines = 1,
    this.keyboardType,
    this.errorText,
    this.hintText = '',
    this.maxLength,
  });

  final int? maxLength;
  final String hintText;
  final String label;
  final TextEditingController controller;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null;
    final borderColor = hasError ? AppColors.primary : AppColors.border;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.caption.copyWith(
            color: hasError ? AppColors.primary : null,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        TextField(
          maxLength: maxLength,
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: AppTypography.body,
          decoration: InputDecoration(
            hintText: hintText,
            errorText: errorText,
            errorStyle: AppTypography.small.copyWith(color: AppColors.primary),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.card),
              borderSide: BorderSide(color: borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.card),
              borderSide: BorderSide(color: borderColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.card),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.card),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}
