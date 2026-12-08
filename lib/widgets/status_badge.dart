// lib/widgets/status_badge.dart
import 'package:flutter/material.dart';
import '../models/translation_entry.dart';

class StatusBadge extends StatelessWidget {
  final EntryStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color fgColor;

    switch (status) {
      case EntryStatus.draft:
        bgColor = Colors.grey.shade200;
        fgColor = Colors.grey.shade800;
        break;
      case EntryStatus.needsReview:
        bgColor = Colors.amber.shade100;
        fgColor = Colors.amber.shade900;
        break;
      case EntryStatus.approved:
        bgColor = Colors.green.shade100;
        fgColor = Colors.green.shade900;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.labelFa,
        style: TextStyle(
          color: fgColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
