// lib/models/translation_entry.dart
enum EntryStatus {
  draft,
  needsReview,
  approved;

  static EntryStatus fromJson(String value) {
    switch (value) {
      case 'draft':
        return EntryStatus.draft;
      case 'needs_review':
        return EntryStatus.needsReview;
      case 'approved':
        return EntryStatus.approved;
      default:
        return EntryStatus.draft;
    }
  }

  String toJson() {
    switch (this) {
      case EntryStatus.draft:
        return 'draft';
      case EntryStatus.needsReview:
        return 'needs_review';
      case EntryStatus.approved:
        return 'approved';
    }
  }

  String get labelFa {
    switch (this) {
      case EntryStatus.draft:
        return 'پیش‌نویس';
      case EntryStatus.needsReview:
        return 'نیاز به بازبینی';
      case EntryStatus.approved:
        return 'تاییدشده';
    }
  }
}

class TranslationEntry {
  final String value;
  final String? description;
  final List<String> params;
  final EntryStatus status;
  final int? maxLength;

  const TranslationEntry({
    required this.value,
    this.description,
    this.params = const [],
    required this.status,
    this.maxLength,
  });

  static final RegExp _placeholderRegex = RegExp(r'\{([a-z][a-z0-9_]*)\}');

  Set<String> extractPlaceholders() {
    return _placeholderRegex
        .allMatches(value)
        .map((match) => match.group(1)!)
        .toSet();
  }

  bool get hasMatchingParams {
    final placeholders = extractPlaceholders();
    final declared = params.toSet();
    return placeholders.length == declared.length &&
        placeholders.containsAll(declared);
  }

  factory TranslationEntry.fromJson(Map<String, dynamic> json) {
    return TranslationEntry(
      value: json['value'] as String? ?? '',
      description: json['description'] as String?,
      params:
          (json['params'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          const [],
      status: EntryStatus.fromJson(json['status'] as String? ?? 'draft'),
      maxLength: json['maxLength'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      if (description != null && description!.trim().isNotEmpty)
        'description': description,
      if (params.isNotEmpty) 'params': params,
      'status': status.toJson(),
      if (maxLength != null) 'maxLength': maxLength,
    };
  }

  TranslationEntry copyWith({
    String? value,
    String? description,
    List<String>? params,
    EntryStatus? status,
    int? maxLength,
  }) {
    return TranslationEntry(
      value: value ?? this.value,
      description: description ?? this.description,
      params: params ?? this.params,
      status: status ?? this.status,
      maxLength: maxLength ?? this.maxLength,
    );
  }
}
