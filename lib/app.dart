import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/auth_cubit.dart';
import 'bloc/settings_cubit.dart';
import 'l10n/app_localizations.dart';
import 'repositories/action_repository.dart';
import 'repositories/air_quality_repository.dart';
import 'repositories/auth_repository.dart';
import 'repositories/profile_repository.dart';
import 'screens/auth_screen.dart';
import 'screens/home_shell.dart';
import 'screens/onboarding_screen.dart';
import 'services/air_quality_api.dart';
import 'services/dio_client.dart';
import 'services/notification_service.dart';
import 'services/preferences_service.dart';
import 'utils/app_theme.dart';

class EcoTrackerApp extends StatelessWidget {
  const EcoTrackerApp({super.key, required this.preferences});

  final PreferencesService preferences;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => ProfileRepository()),
        RepositoryProvider(
          create: (context) => AuthRepository(
            profiles: context.read<ProfileRepository>(),
          ),
        ),
        RepositoryProvider(create: (_) => ActionRepository()),
        RepositoryProvider(
          create: (_) => AirQualityRepository(AirQualityApi(createDio())),
        ),
        RepositoryProvider(create: (_) => NotificationService()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => SettingsCubit(preferences)),
          BlocProvider(
            create: (context) => AuthCubit(context.read<AuthRepository>()),
          ),
        ],
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settings) => MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: settings.themeMode,
            locale: settings.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const _Root(),
          ),
        ),
      ),
    );
  }
}

/// Решает, что показать: первый запуск, вход или само приложение.
class _Root extends StatelessWidget {
  const _Root();

  @override
  Widget build(BuildContext context) {
    final onboardingDone = context.select<SettingsCubit, bool>(
      (cubit) => cubit.state.onboardingDone,
    );

    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (a, b) => a.status != b.status || a.uid != b.uid,
      builder: (context, auth) {
        final Widget child;
        if (auth.status == AuthStatus.unknown) {
          child = const Scaffold(
            key: ValueKey('splash'),
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (auth.status == AuthStatus.signedIn) {
          child = HomeShell(
            key: ValueKey(auth.uid),
            uid: auth.uid!,
            email: auth.email ?? '',
          );
        } else if (!onboardingDone) {
          child = const OnboardingScreen(key: ValueKey('onboarding'));
        } else {
          child = const AuthScreen(key: ValueKey('auth'));
        }

        // Анимация 1: плавная смена корневых экранов.
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          child: child,
        );
      },
    );
  }
}
