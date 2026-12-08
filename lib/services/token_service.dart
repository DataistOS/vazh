// lib/services/token_service.dart
import 'dart:math';
import '../models/access_token.dart';

class TokenService {
  final Random _random = Random.secure();

  AccessToken createToken({required String name, required TokenScope scope}) {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final randomPart = List.generate(
      32,
      (_) => chars[_random.nextInt(chars.length)],
    ).join();

    return AccessToken(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name.trim(),
      tokenValue: 'vazh_$randomPart',
      scope: scope,
      createdAt: DateTime.now(),
    );
  }
}
