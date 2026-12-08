// lib/services/entry_validator_service.dart
import '../models/locale_document.dart';
import '../models/translation_entry.dart';
import '../models/validation_issue.dart';

class EntryValidatorService {
  static final RegExp _keyPattern = RegExp(
    r'^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*){2,}$',
  );
  static final RegExp _paramPattern = RegExp(r'^[a-z][a-z0-9_]*$');

  List<ValidationIssue> validateKeyAndEntry(
    String key,
    TranslationEntry entry,
  ) {
    final issues = <ValidationIssue>[];

    if (!_keyPattern.hasMatch(key)) {
      issues.add(
        ValidationIssue(
          key: key,
          message:
              'فرمت کلید نامعتبر است. الگوی درست: domain.section.element_name',
        ),
      );
    }

    if (entry.value.trim().isEmpty) {
      issues.add(
        ValidationIssue(
          key: key,
          message: 'مقدار متن (value) نمی‌تواند خالی باشد.',
        ),
      );
    }

    for (final param in entry.params) {
      if (!_paramPattern.hasMatch(param)) {
        issues.add(
          ValidationIssue(
            key: key,
            message: 'نام پارامتر "$param" معتبر نیست.',
          ),
        );
      }
    }

    final placeholders = entry.extractPlaceholders();
    final declaredParams = entry.params.toSet();

    for (final p in placeholders) {
      if (!declaredParams.contains(p)) {
        issues.add(
          ValidationIssue(
            key: key,
            message: 'جای‌نگهدار {$p} در متن هست ولی در params تعریف نشده است.',
          ),
        );
      }
    }

    for (final p in declaredParams) {
      if (!placeholders.contains(p)) {
        issues.add(
          ValidationIssue(
            key: key,
            message:
                'پارامتر "$p" در params تعریف شده ولی در متن استفاده نشده است.',
          ),
        );
      }
    }

    if (entry.status == EntryStatus.approved &&
        (entry.description == null || entry.description!.trim().isEmpty)) {
      issues.add(
        ValidationIssue(
          key: key,
          message: 'برای وضعیت approved وارد کردن description الزامی است.',
        ),
      );
    }

    if (entry.maxLength != null && entry.value.length > entry.maxLength!) {
      issues.add(
        ValidationIssue(
          key: key,
          message:
              'طول متن (${entry.value.length}) از maxLength (${entry.maxLength}) بیشتر است.',
          severity: IssueSeverity.warning,
        ),
      );
    }

    return issues;
  }

  List<ValidationIssue> validateDocument(LocaleDocument document) {
    final issues = <ValidationIssue>[];
    document.entries.forEach((key, entry) {
      issues.addAll(validateKeyAndEntry(key, entry));
    });
    return issues;
  }
}
