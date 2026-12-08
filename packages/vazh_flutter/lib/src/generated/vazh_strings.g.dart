// GENERATED CODE - DO NOT MODIFY BY HAND
// Auto-generated from assets/locales/*.json

import '../vazh_client.dart';

class VazhStrings {
  final VazhClient _client;

  const VazhStrings(this._client);

  String authLoginWelcomeUser({required Object name}) {
    return _client.translate('auth.login.welcome_user', params: {'name': name});
  }

  String get coreActionsSave => _client.translate('core.actions.save');
}

extension VazhClientStringsExtension on VazhClient {
  VazhStrings get strings => VazhStrings(this);
}
