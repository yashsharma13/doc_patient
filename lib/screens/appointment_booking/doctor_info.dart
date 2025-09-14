import 'package:flutter/material.dart';

class DoctorInfo extends StatelessWidget {
  final String name;
  final String degree;
  final String specialization;
  final int experience;
  final int fee;

  const DoctorInfo({
    super.key,
    required this.name,
    required this.degree,
    required this.specialization,
    required this.experience,
    required this.fee,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          "$degree • $specialization",
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: 16,
            color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "$experience years experience",
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 14,
            color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.star, color: Colors.orange.shade400, size: 18),
            const SizedBox(width: 4),
            const Spacer(),
            Text(
              "₹$fee",
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.green, // ✅ Always green
              ),
            ),
          ],
        ),
      ],
    );
  }
}
