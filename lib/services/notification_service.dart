import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

/// Выполняется в отдельном изоляте, когда приложение в фоне. Само уведомление
/// показывает Android, поэтому здесь достаточно записи в лог.
@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint('FCM background: ${message.messageId}');
}

/// Обёртка над Firebase Cloud Messaging.
class NotificationService {
  FirebaseMessaging get _messaging => FirebaseMessaging.instance;

  Future<bool> requestPermission() async {
    final settings = await _messaging.requestPermission();
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  Future<String?> getToken() => _messaging.getToken();

  Future<void> deleteToken() => _messaging.deleteToken();

  Stream<String> get tokenRefresh => _messaging.onTokenRefresh;

  /// Сообщения при открытом приложении.
  Stream<RemoteMessage> get foreground => FirebaseMessaging.onMessage;

  /// Нажатие на уведомление, когда приложение было свёрнуто.
  Stream<RemoteMessage> get opened => FirebaseMessaging.onMessageOpenedApp;

  /// Нажатие на уведомление, которое запустило закрытое приложение.
  Future<RemoteMessage?> get initialMessage => _messaging.getInitialMessage();
}
