import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/state/moderation_provider.dart';
import '../../../data/repositories/moderation_repository.dart';

class UnblockButton extends ConsumerStatefulWidget {
  const UnblockButton({super.key, required this.userId});

  final String userId;

  @override
  ConsumerState<UnblockButton> createState() => _UnblockButtonState();
}

class _UnblockButtonState extends ConsumerState<UnblockButton> {
  bool _busy = false;

  Future<void> _unblock() async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    var message = l10n.userUnblocked;
    try {
      await ref.read(blockedUsersProvider.notifier).unblock(widget.userId);
    } on ModerationException catch (e) {
      message = e.message;
    }
    if (mounted) setState(() => _busy = false);
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: _busy ? null : _unblock,
    child: Text(AppLocalizations.of(context)!.unblock),
  );
}
