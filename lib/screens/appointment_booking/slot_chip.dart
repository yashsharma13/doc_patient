import 'package:flutter/material.dart';

class SlotChip extends StatelessWidget {
  final String time;
  final bool isSelected;

  const SlotChip({super.key, required this.time, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        time,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          color: isSelected ? Colors.white : theme.textTheme.bodyMedium?.color,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
