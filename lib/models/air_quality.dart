/// DTO ответа Open-Meteo Air Quality API.
class AirQualityResponse {
  const AirQualityResponse({this.current});

  final CurrentAir? current;

  factory AirQualityResponse.fromJson(Map<String, dynamic> json) {
    final current = json['current'];
    return AirQualityResponse(
      current:
          current is Map<String, dynamic> ? CurrentAir.fromJson(current) : null,
    );
  }
}

class CurrentAir {
  const CurrentAir({
    required this.time,
    this.aqi,
    this.pm25,
    this.pm10,
    this.no2,
    this.ozone,
  });

  final DateTime? time;
  final int? aqi;
  final double? pm25;
  final double? pm10;
  final double? no2;
  final double? ozone;

  factory CurrentAir.fromJson(Map<String, dynamic> json) => CurrentAir(
        time: DateTime.tryParse(json['time'] as String? ?? ''),
        aqi: (json['european_aqi'] as num?)?.round(),
        pm25: (json['pm2_5'] as num?)?.toDouble(),
        pm10: (json['pm10'] as num?)?.toDouble(),
        no2: (json['nitrogen_dioxide'] as num?)?.toDouble(),
        ozone: (json['ozone'] as num?)?.toDouble(),
      );

  AqiLevel? get level => aqi == null ? null : AqiLevel.of(aqi!);
}

/// Границы европейского индекса качества воздуха.
enum AqiLevel {
  good(20),
  fair(40),
  moderate(60),
  poor(80),
  veryPoor(100),
  extreme(null);

  const AqiLevel(this.max);

  final int? max;

  static AqiLevel of(int aqi) => values.firstWhere(
        (level) => level.max == null || aqi <= level.max!,
      );
}
