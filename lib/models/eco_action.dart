import 'package:cloud_firestore/cloud_firestore.dart';

/// Категория действия. [basePoints] начисляется за единицу количества.
enum EcoCategory {
  transport(10),
  waste(5),
  water(5),
  energy(5),
  food(8),
  nature(20);

  const EcoCategory(this.basePoints);

  final int basePoints;

  static EcoCategory fromName(String? name) => values.firstWhere(
        (category) => category.name == name,
        orElse: () => EcoCategory.nature,
      );
}

/// Основная сущность приложения: users/{uid}/actions/{id}.
class EcoAction {
  const EcoAction({
    required this.id,
    required this.title,
    required this.category,
    required this.quantity,
    required this.date,
    this.note = '',
  });

  final String id;
  final String title;
  final EcoCategory category;
  final int quantity;
  final DateTime date;
  final String note;

  int get points => category.basePoints * quantity;

  factory EcoAction.fromMap(String id, Map<String, dynamic> map) => EcoAction(
        id: id,
        title: map['title'] as String? ?? '',
        category: EcoCategory.fromName(map['category'] as String?),
        quantity: (map['quantity'] as num?)?.toInt() ?? 1,
        date: (map['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
        note: map['note'] as String? ?? '',
      );

  Map<String, dynamic> toMap() => {
        'title': title,
        'category': category.name,
        'quantity': quantity,
        'points': points,
        'date': Timestamp.fromDate(date),
        'note': note,
      };
}
