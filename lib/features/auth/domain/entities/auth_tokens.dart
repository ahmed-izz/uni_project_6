class AuthTokens {
  final String accessToken;
  final String? refreshToken;
  final String? userEmail;

  const AuthTokens({
    required this.accessToken,
    this.refreshToken,
    this.userEmail,
  });
}