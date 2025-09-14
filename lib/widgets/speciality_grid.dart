import 'package:flutter/material.dart';
import 'speciality_tile.dart';

class SpecialityGrid extends StatelessWidget {
  final List<Map<String, dynamic>> specialities;
  final String? selected;
  final Function(String label) onSelect;

  const SpecialityGrid({
    super.key,
    required this.specialities,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: specialities.map((spec) {
        final bgColor = isDark ? spec['darkColor'] : spec['lightColor'];
        final borderColor = isDark ? spec['darkBorder'] : spec['lightBorder'];

        return SpecialityTile(
          label: spec['label'],
          icon: spec['icon'],
          backgroundColor: bgColor,
          borderColor: borderColor,
          isSelected: selected == spec['label'],
          onTap: () => onSelect(spec['label']),
        );
      }).toList(),
    );
  }
}
