/// Города для запроса качества воздуха.
enum City {
  almaty(43.25, 76.95, 'Алматы', 'Алматы', 'Almaty'),
  astana(51.17, 71.43, 'Астана', 'Астана', 'Astana'),
  shymkent(42.32, 69.59, 'Шымкент', 'Шымкент', 'Shymkent'),
  karaganda(49.80, 73.10, 'Караганда', 'Қарағанды', 'Karaganda'),
  aktobe(50.28, 57.21, 'Актобе', 'Ақтөбе', 'Aktobe'),
  atyrau(47.11, 51.92, 'Атырау', 'Атырау', 'Atyrau'),
  ustKamenogorsk(49.95, 82.61, 'Усть-Каменогорск', 'Өскемен', 'Oskemen');

  const City(this.latitude, this.longitude, this._ru, this._kk, this._en);

  final double latitude;
  final double longitude;
  final String _ru;
  final String _kk;
  final String _en;

  String title(String languageCode) => switch (languageCode) {
        'kk' => _kk,
        'en' => _en,
        _ => _ru,
      };

  static City fromName(String? name) =>
      values.firstWhere((city) => city.name == name, orElse: () => almaty);
}
