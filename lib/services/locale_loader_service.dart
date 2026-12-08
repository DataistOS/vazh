// services/locale_loader_service.dart
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/locale_document.dart';

class LocaleLoaderService {
  Future<LocaleDocument> loadLocaleAsset(String assetPath) async {
    final rawContent = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(rawContent) as Map<String, dynamic>;
    return LocaleDocument.fromJson(decoded);
  }

  Future<Map<String, dynamic>> loadGlossaryAsset(String assetPath) async {
    final rawContent = await rootBundle.loadString(assetPath);
    return jsonDecode(rawContent) as Map<String, dynamic>;
  }
}
