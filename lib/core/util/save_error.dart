import '../../data/api/api_error.dart';
import '../l10n/app_localizations.dart';

/// The backend's English rejection from its offensive-language filter.
const _notAllowed = "This text contains language that isn't allowed.";

String localizeApiMessage(AppLocalizations l10n, String message) =>
    message == _notAllowed ? l10n.textNotAllowed : message;

/// Message for a failed provider save, naming the refused field if known.
String saveErrorMessage(AppLocalizations l10n, Object error) {
  if (error is! StateError) return l10n.genericLoadError;
  final message = localizeApiMessage(l10n, error.message);
  final field = error is ApiFieldError ? _fieldLabel(l10n, error.field) : null;
  return field == null ? message : '$field: $message';
}

String? _fieldLabel(AppLocalizations l10n, String field) => switch (field) {
  'title' => l10n.fieldTitle,
  'subtitle' => l10n.fieldSubtitle,
  'description' => l10n.fieldDescription,
  'highlights' => l10n.fieldHighlights,
  'neighborhood' => l10n.fieldNeighborhood,
  'contacts' => l10n.contacts,
  'display_name' => l10n.displayName,
  'bio' => l10n.about,
  'credentials' => l10n.qualifications,
  'subjects' => l10n.subjects,
  'availability' => l10n.availability,
  'city' => l10n.cityLabel,
  _ => null,
};
