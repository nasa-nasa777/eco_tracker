import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/profile_repository.dart';
import '../services/notification_service.dart';
import 'navigation_cubit.dart';

class PushEvent {
  const PushEvent({
    required this.title,
    required this.body,
    required this.tab,
    required this.opened,
  });

  factory PushEvent.from(RemoteMessage message, {required bool opened}) =>
      PushEvent(
        title: message.notification?.title ?? '',
        body: message.notification?.body ?? '',
        tab: AppTab.fromName(message.data['tab']),
        opened: opened,
      );

  final String title;
  final String body;
  final AppTab tab;

  /// true, если пользователь нажал на системное уведомление.
  final bool opened;
}

class NotificationsState {
  const NotificationsState({this.granted, this.token, this.event});

  final bool? granted;
  final String? token;
  final PushEvent? event;

  NotificationsState copyWith({
    bool? granted,
    String? token,
    PushEvent? event,
  }) =>
      NotificationsState(
        granted: granted ?? this.granted,
        token: token ?? this.token,
        event: event ?? this.event,
      );
}

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._service, this._profiles, this._uid)
      : super(const NotificationsState());

  final NotificationService _service;
  final ProfileRepository _profiles;
  final String _uid;
  final List<StreamSubscription<Object?>> _subscriptions = [];

  Future<void> start() async {
    _subscriptions.addAll([
      _service.foreground.listen((m) => _push(m, opened: false)),
      _service.opened.listen((m) => _push(m, opened: true)),
      _service.tokenRefresh.listen(_saveToken),
    ]);

    try {
      final initial = await _service.initialMessage;
      if (initial != null) _push(initial, opened: true);

      final granted = await _service.requestPermission();
      if (isClosed) return;
      emit(state.copyWith(granted: granted));

      final token = await _service.getToken();
      if (token != null) await _saveToken(token);
    } catch (error) {
      // Без Google Play или сети приложение работает дальше, но без push.
      debugPrint('FCM start failed: $error');
    }
  }

  void _push(RemoteMessage message, {required bool opened}) {
    if (isClosed) return;
    emit(state.copyWith(event: PushEvent.from(message, opened: opened)));
  }

  Future<void> _saveToken(String token) async {
    if (isClosed) return;
    emit(state.copyWith(token: token));
    try {
      await _profiles.saveToken(_uid, token);
    } catch (error) {
      debugPrint('FCM token not saved: $error');
    }
  }

  /// Перед выходом отвязывает устройство, чтобы push чужого аккаунта
  /// не приходили следующему пользователю.
  Future<void> detach() async {
    try {
      await _profiles.removeToken(_uid);
      await _service.deleteToken().timeout(const Duration(seconds: 5));
    } catch (error) {
      debugPrint('FCM detach failed: $error');
    }
  }

  @override
  Future<void> close() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    return super.close();
  }
}
