import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/eco_action.dart';

extension CategoryStyle on EcoCategory {
  IconData get icon => switch (this) {
        EcoCategory.transport => Icons.directions_bike,
        EcoCategory.waste => Icons.recycling,
        EcoCategory.water => Icons.water_drop,
        EcoCategory.energy => Icons.bolt,
        EcoCategory.food => Icons.restaurant,
        EcoCategory.nature => Icons.park,
      };

  Color get color => switch (this) {
        EcoCategory.transport => const Color(0xFF2F6FB3),
        EcoCategory.waste => const Color(0xFF8A5A2B),
        EcoCategory.water => const Color(0xFF14808C),
        EcoCategory.energy => const Color(0xFFB07A00),
        EcoCategory.food => const Color(0xFFB4483C),
        EcoCategory.nature => const Color(0xFF1F7A4D),
      };

  String label(AppLocalizations l10n) => switch (this) {
        EcoCategory.transport => l10n.catTransport,
        EcoCategory.waste => l10n.catWaste,
        EcoCategory.water => l10n.catWater,
        EcoCategory.energy => l10n.catEnergy,
        EcoCategory.food => l10n.catFood,
        EcoCategory.nature => l10n.catNature,
      };
}

class CategoryIcon extends StatelessWidget {
  const CategoryIcon(this.category, {super.key, this.size = 44});

  final EcoCategory category;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: category.color,
          borderRadius: BorderRadius.circular(size * 0.3),
        ),
        child: Icon(category.icon, color: Colors.white, size: size * 0.55),
      );
}
