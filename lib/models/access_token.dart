// lib/models/access_token.dart
enum TokenScope {
  readOnly,
  ciSync,
  admin;

  String get labelFa {
    switch (this) {
      case TokenScope.readOnly:
        return 'فقط خواندنی (SDK/App)';
      case TokenScope.ciSync:
        return 'همگام‌سازی و بیلد (CI/CD)';
      case TokenScope.admin:
        return 'مدیریتی (پنل و تنظیمات)';
    }
  }
}

class AccessToken {
  final String id;
  final String name;
  final String tokenValue;
  final TokenScope scope;
  final DateTime createdAt;
  final bool isRevoked;

  const AccessToken({
    required this.id,
    required this.name,
    required this.tokenValue,
    required this.scope,
    required this.createdAt,
    this.isRevoked = false,
  });

  AccessToken copyWith({
    String? id,
    String? name,
    String? tokenValue,
    TokenScope? scope,
    DateTime? createdAt,
    bool? isRevoked,
  }) {
    return AccessToken(
      id: id ?? this.id,
      name: name ?? this.name,
      tokenValue: tokenValue ?? this.tokenValue,
      scope: scope ?? this.scope,
      createdAt: createdAt ?? this.createdAt,
      isRevoked: isRevoked ?? this.isRevoked,
    );
  }
}
