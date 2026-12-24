import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'services/notification_service.dart';
import 'services/preferences_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await PreferencesService.create();

  try {
    // На Android параметры берутся из android/app/google-services.json.
    await Firebase.initializeApp();
  } catch (error) {
    runApp(FirebaseSetupApp(error: error));
    return;
  }

  FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);
  runApp(EcoTrackerApp(preferences: preferences));
}

/// Показывается, если проект собран без файла google-services.json.
class FirebaseSetupApp extends StatelessWidget {
  const FirebaseSetupApp({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: SelectableText(
                'Firebase не настроен.\n\n'
                'Положите google-services.json в папку android/app '
                'и соберите приложение заново.\n\n$error',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
