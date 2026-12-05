import 'package:week6_api_app/features/auth/domain/entities/auth_tokens.dart';

class AuthResponseModel extends AuthTokens {
  const AuthResponseModel({
    required super.accessToken,
    super.refreshToken,
    super.userEmail,
  });

  factory AuthResponseModel.fromJson(
    Map<String, dynamic> json, {
    String? email,
  }) {
    final token = (json['accessToken'] ?? json['token'] ?? '').toString();
    final refresh = json['refreshToken']?.toString();
    final resolvedEmail = (json['email'] ?? json['userEmail'] ?? email)?.toString();

    return AuthResponseModel(
      accessToken: token,
      refreshToken: refresh,
      userEmail: resolvedEmail,
    );
  }
}