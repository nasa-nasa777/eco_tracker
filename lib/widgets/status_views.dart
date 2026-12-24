import 'package:flutter/material.dart';

import '../bloc/actions_cubit.dart';
import '../l10n/app_localizations.dart';
import '../utils/app_error.dart';
import '../utils/firestore_write.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

/// Пустой экран или ошибка. Кнопка «Повторить» видна, если есть [onRetry].
class MessageView extends StatelessWidget {
  const MessageView({
    super.key,
    required this.icon,
    required this.text,
    this.onRetry,
  });

  MessageView.error(
    BuildContext context,
    AppError? error, {
    super.key,
    required this.onRetry,
  })  : icon = Icons.cloud_off,
        text = (error ?? AppError.unknown).message(
          AppLocalizations.of(context),
        );

  final IconData icon;
  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: theme.colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              text,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(AppLocalizations.of(context).retry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

void showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

/// Единое сообщение об итоге записи: успех, очередь без сети или ошибка.
void showOutcome(BuildContext context, Outcome outcome, String success) {
  final l10n = AppLocalizations.of(context);
  final text = switch (outcome) {
    (result: _, error: final AppError error) => error.message(l10n),
    (result: WriteResult.queued, error: _) => l10n.queued,
    _ => success,
  };
  showMessage(context, text);
}

Future<bool> confirm(
  BuildContext context, {
  required String text,
  required String action,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      content: Text(text),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(AppLocalizations.of(dialogContext).cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(action),
        ),
      ],
    ),
  );
  return result ?? false;
}
