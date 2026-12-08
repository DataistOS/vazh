// lib/widgets/validation_banner.dart
import 'package:flutter/material.dart';
import '../models/validation_issue.dart';

class ValidationBanner extends StatelessWidget {
  final List<ValidationIssue> issues;

  const ValidationBanner({super.key, required this.issues});

  @override
  Widget build(BuildContext context) {
    if (issues.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      color: Colors.red.shade50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'موارد نیازمند اصلاح:',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
            ),
            const SizedBox(height: 6),
            ...issues.map(
              (issue) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• [${issue.key}] ${issue.message}',
                  style: TextStyle(
                    color: issue.severity == IssueSeverity.error
                        ? Colors.red.shade900
                        : Colors.orange.shade900,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
