// lib/models/locale_document.dart
import 'locale_meta.dart';
import 'translation_entry.dart';

class LocaleDocument {
  final LocaleMeta meta;
  final Map<String, TranslationEntry> entries;

  const LocaleDocument({required this.meta, required this.entries});

  factory LocaleDocument.fromJson(Map<String, dynamic> json) {
    final rawEntries = json['entries'] as Map<String, dynamic>? ?? const {};
    return LocaleDocument(
      meta: LocaleMeta.fromJson(
        json['meta'] as Map<String, dynamic>? ?? const {},
      ),
      entries: rawEntries.map(
        (key, value) => MapEntry(
          key,
          TranslationEntry.fromJson(value as Map<String, dynamic>? ?? const {}),
        ),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'meta': meta.toJson(),
      'entries': entries.map((key, entry) => MapEntry(key, entry.toJson())),
    };
  }

  LocaleDocument copyWith({
    LocaleMeta? meta,
    Map<String, TranslationEntry>? entries,
  }) {
    return LocaleDocument(
      meta: meta ?? this.meta,
      entries: entries ?? this.entries,
    );
  }
}
