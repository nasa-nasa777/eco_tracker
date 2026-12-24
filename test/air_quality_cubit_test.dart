import 'package:dio/dio.dart';
import 'package:eco_tracker/bloc/air_quality_cubit.dart';
import 'package:eco_tracker/models/air_quality.dart';
import 'package:eco_tracker/models/city.dart';
import 'package:eco_tracker/repositories/air_quality_repository.dart';
import 'package:eco_tracker/utils/app_error.dart';
import 'package:eco_tracker/utils/load_status.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeRepository implements AirQualityRepository {
  FakeRepository(this.answer);

  final Future<CurrentAir?> Function() answer;

  @override
  Future<CurrentAir?> fetch(City city) => answer();
}

void main() {
  test('DTO разбирает ответ Open-Meteo', () {
    final response = AirQualityResponse.fromJson({
      'current': {
        'time': '2026-12-24T16:00',
        'european_aqi': 69,
        'pm10': 48.4,
        'pm2_5': 46.8,
        'nitrogen_dioxide': 39.6,
        'ozone': 52.0,
      },
    });
    expect(response.current!.aqi, 69);
    expect(response.current!.level, AqiLevel.poor);
    expect(response.current!.pm25, 46.8);
  });

  test('успешный ответ', () async {
    final cubit = AirQualityCubit(
      FakeRepository(() async => const CurrentAir(time: null, aqi: 15)),
    );
    await cubit.load(City.almaty);
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.air!.level, AqiLevel.good);
    await cubit.close();
  });

  test('пустой ответ', () async {
    final cubit = AirQualityCubit(FakeRepository(() async => null));
    await cubit.load(City.almaty);
    expect(cubit.state.status, LoadStatus.empty);
    await cubit.close();
  });

  test('нет сети', () async {
    final cubit = AirQualityCubit(
      FakeRepository(
        () async => throw DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.connectionError,
        ),
      ),
    );
    await cubit.load(City.almaty);
    expect(cubit.state.status, LoadStatus.failure);
    expect(cubit.state.error, AppError.network);
    await cubit.close();
  });
}
