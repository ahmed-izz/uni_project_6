import 'package:week6_api_app/features/auth/domain/entities/auth_tokens.dart';

abstract class AuthRepository {
  Future<void> register({
    required String email,
    required String password,
  });

  Future<AuthTokens> login({
    required String email,
    required String password,
  });

  Future<void> logout();
}