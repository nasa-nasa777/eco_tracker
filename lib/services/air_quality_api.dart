import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/air_quality.dart';

part 'air_quality_api.g.dart';

/// Открытый API без ключа: https://open-meteo.com/en/docs/air-quality-api
@RestApi(baseUrl: 'https://air-quality-api.open-meteo.com/v1')
abstract class AirQualityApi {
  factory AirQualityApi(Dio dio, {String? baseUrl}) = _AirQualityApi;

  @GET('/air-quality')
  Future<AirQualityResponse> getCurrent({
    @Query('latitude') required double latitude,
    @Query('longitude') required double longitude,
    @Query('current')
    String current = 'european_aqi,pm2_5,pm10,nitrogen_dioxide,ozone',
    @Query('timezone') String timezone = 'auto',
  });
}
