import 'package:eco_tracker/models/eco_action.dart';
import 'package:eco_tracker/models/eco_stats.dart';
import 'package:flutter_test/flutter_test.dart';

EcoAction action(
  DateTime date, {
  EcoCategory category = EcoCategory.waste,
  int quantity = 1,
}) =>
    EcoAction(
      id: '$date',
      title: 'test',
      category: category,
      quantity: quantity,
      date: date,
    );

void main() {
  // Среда.
  final now = DateTime(2026, 12, 23, 12);

  test('без действий всё по нулям и достижений нет', () {
    final stats = EcoStats.from(const [], now: now);
    expect(stats.totalPoints, 0);
    expect(stats.streak, 0);
    expect(stats.level, 1);
    expect(stats.unlocked, isEmpty);
  });

  test('баллы равны базе категории, умноженной на количество', () {
    expect(
      action(now, category: EcoCategory.nature, quantity: 3).points,
      60,
    );
  });

  test('в цель недели входят дни с понедельника', () {
    final stats = EcoStats.from(
      [
        action(DateTime(2026, 12, 21)), // понедельник
        action(DateTime(2026, 12, 20)), // воскресенье прошлой недели
      ],
      now: now,
    );
    expect(stats.weekPoints, 5);
    expect(stats.totalPoints, 10);
  });

  test('серия не сгорает, пока сегодня ещё нет записи', () {
    final stats = EcoStats.from(
      [
        action(DateTime(2026, 12, 22)),
        action(DateTime(2026, 12, 21)),
        action(DateTime(2026, 12, 20)),
      ],
      now: now,
    );
    expect(stats.streak, 3);
    expect(stats.unlocked, contains(Achievement.streak3));
    expect(stats.unlocked, isNot(contains(Achievement.streak7)));
  });

  test('пропуск дня обнуляет текущую серию, но не достижение', () {
    final stats = EcoStats.from(
      [
        action(DateTime(2026, 12, 12)),
        action(DateTime(2026, 12, 11)),
        action(DateTime(2026, 12, 10)),
      ],
      now: now,
    );
    expect(stats.streak, 0);
    expect(stats.unlocked, contains(Achievement.streak3));
  });

  test('достижение за все категории', () {
    final stats = EcoStats.from(
      [for (final c in EcoCategory.values) action(now, category: c)],
      now: now,
    );
    expect(stats.unlocked, contains(Achievement.all));
  });
}
