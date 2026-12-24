import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/eco_action.dart';
import '../models/eco_stats.dart';
import '../repositories/action_repository.dart';
import '../utils/app_error.dart';
import '../utils/firestore_write.dart';
import '../utils/load_status.dart';

class ActionsState {
  const ActionsState({
    this.status = LoadStatus.loading,
    this.actions = const [],
    this.error,
  });

  final LoadStatus status;
  final List<EcoAction> actions;
  final AppError? error;

  EcoStats get stats => EcoStats.from(actions);
}

/// Итог операции для сообщения на экране.
typedef Outcome = ({WriteResult? result, AppError? error});

class ActionsCubit extends Cubit<ActionsState> {
  ActionsCubit(this._repository, this._uid) : super(const ActionsState()) {
    subscribe();
  }

  final ActionRepository _repository;
  final String _uid;
  StreamSubscription<List<EcoAction>>? _subscription;

  /// Подписка на Firestore. Вызывается и кнопкой «Повторить».
  void subscribe() {
    _subscription?.cancel();
    emit(const ActionsState());
    _subscription = _repository.watch(_uid).listen(
      (actions) => emit(
        ActionsState(
          status: actions.isEmpty ? LoadStatus.empty : LoadStatus.success,
          actions: actions,
        ),
      ),
      onError: (Object error) {
        if (isClosed) return;
        emit(
          ActionsState(
            status: LoadStatus.failure,
            error: AppError.from(error),
          ),
        );
      },
    );
  }

  Future<Outcome> save(EcoAction action) =>
      _run(() => _repository.save(_uid, action));

  Future<Outcome> delete(String id) =>
      _run(() => _repository.delete(_uid, id));

  Future<Outcome> _run(Future<WriteResult> Function() write) async {
    try {
      return (result: await write(), error: null);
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
