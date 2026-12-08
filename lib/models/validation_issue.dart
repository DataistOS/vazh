// lib/models/validation_issue.dart
enum IssueSeverity { error, warning }

class ValidationIssue {
  final String key;
  final String message;
  final IssueSeverity severity;

  const ValidationIssue({
    required this.key,
    required this.message,
    this.severity = IssueSeverity.error,
  });
}
