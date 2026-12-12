import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';

// Served by Caddy from backend/templates (see backend Caddyfile).
final Uri privacyPolicyUri = Uri.parse(
  'https://support.sabil-life.com/privacy',
);

final Uri termsUri = Uri.parse('https://support.sabil-life.com/terms');

final Uri supportUri = Uri.parse('https://support.sabil-life.com/');

/// Opens [uri] in the browser, telling the user if that isn't possible.
Future<void> openLegalLink(BuildContext context, Uri uri) async {
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    opened = false;
  }
  if (opened || !context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(AppLocalizations.of(context)!.linkOpenFailed)),
  );
}
