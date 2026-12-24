import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth_cubit.dart';
import '../bloc/notifications_cubit.dart';
import '../bloc/profile_cubit.dart';
import '../bloc/settings_cubit.dart';
import '../l10n/app_localizations.dart';
import '../utils/load_status.dart';
import '../widgets/language_selector.dart';
import '../widgets/status_views.dart';
import 'profile_edit_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.email});

  final String email;

  Future<void> _signOut(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final auth = context.read<AuthCubit>();
    final notifications = context.read<NotificationsCubit>();
    final yes = await confirm(
      context,
      text: l10n.signOutConfirm,
      action: l10n.signOut,
    );
    if (!yes) return;
    await notifications.detach();
    await auth.signOut();
  }

  void _edit(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: ProfileEditScreen(profile: cubit.state.profile),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final state = context.watch<ProfileCubit>().state;
    final themeMode = context.select<SettingsCubit, ThemeMode>(
      (cubit) => cubit.state.themeMode,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabProfile)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          switch (state.status) {
            LoadStatus.loading => const SizedBox(
                height: 160,
                child: LoadingView(),
              ),
            LoadStatus.failure => MessageView.error(
                context,
                state.error,
                onRetry: context.read<ProfileCubit>().subscribe,
              ),
            _ => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (state.profile.name.isNotEmpty)
                        Text(state.profile.name, style: text.headlineSmall),
                      Text(email, style: text.bodyLarge),
                      if (state.profile.about.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(state.profile.about),
                      ],
                      const SizedBox(height: 8),
                      Text('${l10n.weekGoalField}: '
                          '${state.profile.weeklyGoal}'),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () => _edit(context),
                        icon: const Icon(Icons.edit),
                        label: Text(l10n.editProfile),
                      ),
                    ],
                  ),
                ),
              ),
          },
          const SizedBox(height: 24),
          Text(l10n.settings, style: text.titleLarge),
          const SizedBox(height: 12),
          Text(l10n.language, style: text.labelLarge),
          const SizedBox(height: 8),
          const LanguageSelector(),
          const SizedBox(height: 16),
          Text(l10n.theme, style: text.labelLarge),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                label: Text(l10n.themeSystem),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                label: Text(l10n.themeLight),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text(l10n.themeDark),
              ),
            ],
            selected: {themeMode},
            onSelectionChanged: (value) =>
                context.read<SettingsCubit>().setTheme(value.first),
          ),
          const SizedBox(height: 16),
          const _NotificationsCard(),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => _signOut(context),
            icon: const Icon(Icons.logout),
            label: Text(l10n.signOut),
          ),
        ],
      ),
    );
  }
}

class _NotificationsCard extends StatelessWidget {
  const _NotificationsCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<NotificationsCubit>().state;
    final token = state.token;
    final granted = state.granted ?? false;

    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              granted ? Icons.notifications_active : Icons.notifications_off,
            ),
            title: Text(l10n.notifications),
            subtitle: Text(granted ? l10n.notifOn : l10n.notifOff),
          ),
          // Токен нужен, чтобы отправить тестовый push из консоли Firebase.
          if (token != null)
            ListTile(
              leading: const Icon(Icons.key),
              title: Text(l10n.notifToken),
              subtitle: Text(
                token,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.copy),
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: token));
                if (context.mounted) showMessage(context, l10n.copied);
              },
            ),
        ],
      ),
    );
  }
}
