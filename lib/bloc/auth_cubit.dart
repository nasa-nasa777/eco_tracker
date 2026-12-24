import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/auth_repository.dart';
import '../utils/app_error.dart';

enum AuthStatus { unknown, signedOut, signedIn }

class AuthState {
  const AuthState({
    this.status = AuthStatus.unknown,
    this.uid,
    this.email,
    this.submitting = false,
    this.error,
  });

  final AuthStatus status;
  final String? uid;
  final String? email;
  final bool submitting;
  final AppError? error;
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState()) {
    _subscription = _repository.userChanges.listen((user) {
      emit(
        user == null
            ? const AuthState(status: AuthStatus.signedOut)
            : AuthState(
                status: AuthStatus.signedIn,
                uid: user.uid,
                email: user.email,
              ),
      );
    });
  }

  final AuthRepository _repository;
  late final StreamSubscription<Object?> _subscription;

  Future<void> signIn(String email, String password) =>
      _submit(() => _repository.signIn(email, password));

  Future<void> signUp(String name, String email, String password) =>
      _submit(() => _repository.signUp(name, email, password));

  Future<void> signOut() => _repository.signOut();

  /// Успешный вход приходит через [AuthRepository.userChanges],
  /// поэтому здесь обрабатываются только ожидание и ошибка.
  Future<void> _submit(Future<void> Function() request) async {
    emit(const AuthState(status: AuthStatus.signedOut, submitting: true));
    try {
      await request();
    } catch (error) {
      if (isClosed || state.status == AuthStatus.signedIn) return;
      emit(
        AuthState(
          status: AuthStatus.signedOut,
          error: AppError.from(error),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
