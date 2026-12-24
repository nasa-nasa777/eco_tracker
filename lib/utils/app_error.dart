import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../l10n/app_localizations.dart';

/// Все ошибки приложения в одном месте: репозитории бросают исключения
/// библиотек, кубиты переводят их сюда, интерфейс показывает [message].
enum AppError {
  credentials,
  emailInUse,
  weakPassword,
  invalidEmail,
  tooManyRequests,
  network,
  permission,
  server,
  unknown;

  static AppError from(Object error) {
    if (error is TimeoutException) return AppError.network;
    if (error is DioException) return _fromDio(error);
    if (error is FirebaseException) return _fromFirebase(error.code);
    return AppError.unknown;
  }

  static AppError _fromDio(DioException error) => switch (error.type) {
        DioExceptionType.connectionError ||
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout =>
          AppError.network,
        DioExceptionType.badResponse => AppError.server,
        _ => AppError.unknown,
      };

  static AppError _fromFirebase(String code) => switch (code) {
        'invalid-credential' ||
        'wrong-password' ||
        'user-not-found' ||
        'user-disabled' =>
          AppError.credentials,
        'email-already-in-use' => AppError.emailInUse,
        'weak-password' => AppError.weakPassword,
        'invalid-email' => AppError.invalidEmail,
        'too-many-requests' => AppError.tooManyRequests,
        'network-request-failed' || 'unavailable' => AppError.network,
        'permission-denied' => AppError.permission,
        'internal' || 'deadline-exceeded' => AppError.server,
        _ => AppError.unknown,
      };

  String message(AppLocalizations l10n) => switch (this) {
        AppError.credentials => l10n.errCredentials,
        AppError.emailInUse => l10n.errEmailInUse,
        AppError.weakPassword => l10n.passwordShort,
        AppError.invalidEmail => l10n.emailInvalid,
        AppError.tooManyRequests => l10n.errTooMany,
        AppError.network => l10n.errNetwork,
        AppError.permission => l10n.errPermission,
        AppError.server => l10n.errServer,
        AppError.unknown => l10n.errUnknown,
      };
}
