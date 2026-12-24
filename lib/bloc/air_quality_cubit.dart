import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/air_quality.dart';
import '../models/city.dart';
import '../repositories/air_quality_repository.dart';
import '../utils/app_error.dart';
import '../utils/load_status.dart';

class AirQualityState {
  const AirQualityState({
    this.status = LoadStatus.loading,
    this.air,
    this.error,
  });

  final LoadStatus status;
  final CurrentAir? air;
  final AppError? error;
}

class AirQualityCubit extends Cubit<AirQualityState> {
  AirQualityCubit(this._repository) : super(const AirQualityState());

  final AirQualityRepository _repository;
  int _request = 0;

  Future<void> load(City city) async {
    // Номер запроса защищает от гонки: ответ по старому городу отбрасывается.
    final request = ++_request;
    emit(const AirQualityState());

    AirQualityState next;
    try {
      final air = await _repository.fetch(city);
      next = AirQualityState(
        status: air == null ? LoadStatus.empty : LoadStatus.success,
        air: air,
      );
    } catch (error) {
      next = AirQualityState(
        status: LoadStatus.failure,
        error: AppError.from(error),
      );
    }
    if (!isClosed && request == _request) emit(next);
  }
}
