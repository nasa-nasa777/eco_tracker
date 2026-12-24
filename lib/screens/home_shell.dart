import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/actions_cubit.dart';
import '../bloc/air_quality_cubit.dart';
import '../bloc/navigation_cubit.dart';
import '../bloc/notifications_cubit.dart';
import '../bloc/profile_cubit.dart';
import '../bloc/settings_cubit.dart';
import '../l10n/app_localizations.dart';
import '../repositories/action_repository.dart';
import '../repositories/air_quality_repository.dart';
import '../repositories/profile_repository.dart';
import '../services/notification_service.dart';
import 'actions_screen.dart';
import 'air_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

/// Каркас с четырьмя вкладками. Кубиты с данными пользователя живут здесь
/// и закрываются при выходе из аккаунта.
class HomeShell extends StatelessWidget {
  const HomeShell({super.key, required this.uid, required this.email});

  final String uid;
  final String email;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => NavigationCubit()),
          BlocProvider(
            create: (context) =>
                ActionsCubit(context.read<ActionRepository>(), uid),
          ),
          BlocProvider(
            create: (context) =>
                ProfileCubit(context.read<ProfileRepository>(), uid),
          ),
          BlocProvider(
            create: (context) =>
                AirQualityCubit(context.read<AirQualityRepository>())
                  ..load(context.read<SettingsCubit>().state.city),
          ),
          BlocProvider(
            lazy: false,
            create: (context) => NotificationsCubit(
              context.read<NotificationService>(),
              context.read<ProfileRepository>(),
              uid,
            )..start(),
          ),
        ],
        child: _Tabs(email: email),
      );
}

class _Tabs extends StatelessWidget {
  const _Tabs({required this.email});

  final String email;

  void _onPush(BuildContext context, PushEvent event) {
    final navigation = context.read<NavigationCubit>();
    void open() {
      Navigator.of(context).popUntil((route) => route.isFirst);
      navigation.select(event.tab);
    }

    // Нажатие на системное уведомление сразу открывает нужную вкладку.
    if (event.opened) open();

    final text = [event.title, event.body].where((s) => s.isNotEmpty);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 6),
          content: Text(text.join('\n')),
          action: event.opened
              ? null
              : SnackBarAction(
                  label: AppLocalizations.of(context).open,
                  onPressed: open,
                ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocListener<NotificationsCubit, NotificationsState>(
      listenWhen: (a, b) => !identical(a.event, b.event) && b.event != null,
      listener: (context, state) => _onPush(context, state.event!),
      child: BlocBuilder<NavigationCubit, AppTab>(
        builder: (context, tab) => Scaffold(
          // IndexedStack сохраняет прокрутку и ввод при смене вкладок.
          body: IndexedStack(
            index: tab.index,
            children: [
              const HomeScreen(),
              const ActionsScreen(),
              const AirScreen(),
              ProfileScreen(email: email),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: tab.index,
            onDestinationSelected: (index) =>
                context.read<NavigationCubit>().select(AppTab.values[index]),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home),
                label: l10n.tabHome,
              ),
              NavigationDestination(
                icon: const Icon(Icons.eco_outlined),
                selectedIcon: const Icon(Icons.eco),
                label: l10n.tabActions,
              ),
              NavigationDestination(
                icon: const Icon(Icons.air),
                label: l10n.tabAir,
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline),
                selectedIcon: const Icon(Icons.person),
                label: l10n.tabProfile,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
