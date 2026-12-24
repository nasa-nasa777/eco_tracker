import '../models/air_quality.dart';
import '../models/city.dart';
import '../services/air_quality_api.dart';

class AirQualityRepository {
  AirQualityRepository(this._api);

  final AirQualityApi _api;

  /// Возвращает null, если API ответил, но данных для города нет.
  Future<CurrentAir?> fetch(City city) async {
    final response = await _api.getCurrent(
      latitude: city.latitude,
      longitude: city.longitude,
    );
    final current = response.current;
    return current?.aqi == null ? null : current;
  }
}
