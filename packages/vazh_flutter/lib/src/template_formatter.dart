// packages/vazh_flutter/lib/src/template_formatter.dart
class TemplateFormatter {
  static final RegExp _tokenRegex = RegExp(r'\{([a-z][a-z0-9_]*)\}');

  String format(String template, Map<String, Object?> params) {
    if (params.isEmpty) {
      return template;
    }

    return template.replaceAllMapped(_tokenRegex, (match) {
      final key = match.group(1)!;
      if (!params.containsKey(key) || params[key] == null) {
        return match.group(0)!;
      }
      return params[key].toString();
    });
  }
}
