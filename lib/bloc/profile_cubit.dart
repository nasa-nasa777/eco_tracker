import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user_profile.dart';
import '../repositories/profile_repository.dart';
import '../utils/app_error.dart';
import '../utils/load_status.dart';
import 'actions_cubit.dart' show Outcome;

class ProfileState {
  const ProfileState({
    this.status = LoadStatus.loading,
    this.profile = const UserProfile(),
    this.error,
  });

  final LoadStatus status;
  final UserProfile profile;
  final AppError? error;
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository, this._uid) : super(const ProfileState()) {
    subscribe();
  }

  final ProfileRepository _repository;
  final String _uid;
  StreamSubscription<UserProfile>? _subscription;

  void subscribe() {
    _subscription?.cancel();
    emit(const ProfileState());
    _subscription = _repository.watch(_uid).listen(
      (profile) => emit(
        ProfileState(status: LoadStatus.success, profile: profile),
      ),
      onError: (Object error) {
        if (isClosed) return;
        emit(
          ProfileState(
            status: LoadStatus.failure,
            error: AppError.from(error),
          ),
        );
      },
    );
  }

  Future<Outcome> save(UserProfile profile) async {
    try {
      return (result: await _repository.save(_uid, profile), error: null);
    } catch (error) {
      return (result: null, error: AppError.from(error));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
