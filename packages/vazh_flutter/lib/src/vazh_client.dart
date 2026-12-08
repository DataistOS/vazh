// packages/vazh_flutter/lib/src/vazh_client.dart
import 'template_formatter.dart';

class VazhClient {
  final String token;
  final String defaultLocale;
  final Map<String, Map<String, String>> _bundles;
  final TemplateFormatter _formatter;

  String _activeLocale;

  VazhClient({
    required this.token,
    required Map<String, Map<String, String>> bundles,
    this.defaultLocale = 'fa',
    String? initialLocale,
    TemplateFormatter? formatter,
  }) : _bundles = bundles,
       _activeLocale = initialLocale ?? defaultLocale,
       _formatter = formatter ?? TemplateFormatter();

  String get activeLocale => _activeLocale;

  void setLocale(String locale) {
    if (_bundles.containsKey(locale)) {
      _activeLocale = locale;
    }
  }

  String translate(
    String key, {
    Map<String, Object?> params = const {},
    String? locale,
  }) {
    final targetLocale = locale ?? _activeLocale;
    final raw =
        _bundles[targetLocale]?[key] ?? _bundles[defaultLocale]?[key] ?? key;
    return _formatter.format(raw, params);
  }
}
