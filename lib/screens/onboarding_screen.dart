import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/settings_cubit.dart';
import '../l10n/app_localizations.dart';
import '../widgets/language_selector.dart';

/// Показывается один раз, при первом запуске.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.eco, size: 112, color: theme.colorScheme.primary),
                const SizedBox(height: 24),
                Text(
                  l10n.onboardTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.onboardText,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 32),
                const LanguageSelector(),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: context.read<SettingsCubit>().finishOnboarding,
                  child: Text(l10n.start),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
