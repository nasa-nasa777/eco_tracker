import 'eco_action.dart';

enum Achievement { first, ten, streak3, streak7, points100, points500, all }

/// Статистика считается из списка действий и нигде не хранится отдельно,
/// поэтому не может разойтись с данными.
class EcoStats {
  const EcoStats({
    required this.totalPoints,
    required this.weekPoints,
    required this.count,
    required this.streak,
    required this.unlocked,
  });

  final int totalPoints;
  final int weekPoints;
  final int count;
  final int streak;
  final Set<Achievement> unlocked;

  int get level => totalPoints ~/ 100 + 1;

  factory EcoStats.from(List<EcoAction> actions, {DateTime? now}) {
    final today = _day(now ?? DateTime.now());
    final monday = DateTime(
      today.year,
      today.month,
      today.day - (today.weekday - 1),
    );

    var total = 0;
    var week = 0;
    final days = <DateTime>{};
    final categories = <EcoCategory>{};
    for (final action in actions) {
      final day = _day(action.date);
      total += action.points;
      if (!day.isBefore(monday)) week += action.points;
      days.add(day);
      categories.add(action.category);
    }

    final current = _currentStreak(days, today);
    final best = _bestStreak(days);

    return EcoStats(
      totalPoints: total,
      weekPoints: week,
      count: actions.length,
      streak: current,
      unlocked: {
        if (actions.isNotEmpty) Achievement.first,
        if (actions.length >= 10) Achievement.ten,
        if (best >= 3) Achievement.streak3,
        if (best >= 7) Achievement.streak7,
        if (total >= 100) Achievement.points100,
        if (total >= 500) Achievement.points500,
        if (categories.length == EcoCategory.values.length) Achievement.all,
      },
    );
  }

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime _previous(DateTime d) =>
      DateTime(d.year, d.month, d.day - 1);

  /// Серия не сгорает, пока сегодняшний день ещё не закончился.
  static int _currentStreak(Set<DateTime> days, DateTime today) {
    var day = days.contains(today) ? today : _previous(today);
    var streak = 0;
    while (days.contains(day)) {
      streak++;
      day = _previous(day);
    }
    return streak;
  }

  static int _bestStreak(Set<DateTime> days) {
    var best = 0;
    for (final start in days) {
      var length = 0;
      var day = start;
      while (days.contains(day)) {
        length++;
        day = _previous(day);
      }
      if (length > best) best = length;
    }
    return best;
  }
}
