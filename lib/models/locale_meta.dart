// lib/models/locale_meta.dart
class LocaleMeta {
  final String locale;
  final String direction;
  final String version;
  final bool isSource;

  const LocaleMeta({
    required this.locale,
    required this.direction,
    required this.version,
    this.isSource = false,
  });

  factory LocaleMeta.fromJson(Map<String, dynamic> json) {
    return LocaleMeta(
      locale: json['locale'] as String? ?? 'fa',
      direction: json['direction'] as String? ?? 'rtl',
      version: json['version'] as String? ?? '0.1.0',
      isSource: json['isSource'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'locale': locale,
      'direction': direction,
      'version': version,
      'isSource': isSource,
    };
  }

  LocaleMeta copyWith({
    String? locale,
    String? direction,
    String? version,
    bool? isSource,
  }) {
    return LocaleMeta(
      locale: locale ?? this.locale,
      direction: direction ?? this.direction,
      version: version ?? this.version,
      isSource: isSource ?? this.isSource,
    );
  }
}
