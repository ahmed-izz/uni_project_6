import 'package:week6_api_app/core/storage/token_storage_service.dart';
import 'package:week6_api_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:week6_api_app/features/auth/domain/entities/auth_tokens.dart';
import 'package:week6_api_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final TokenStorageService _tokenStorage;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required TokenStorageService tokenStorage,
  })  : _remoteDataSource = remoteDataSource,
        _tokenStorage = tokenStorage;

  @override
  Future<void> register({
    required String email,
    required String password,
  }) async {
    await _remoteDataSource.register(email: email, password: password);
  }

  @override
  Future<AuthTokens> login({
    required String email,
    required String password,
  }) async {
    final tokens = await _remoteDataSource.login(
      email: email,
      password: password,
    );

    await _tokenStorage.saveAuthData(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
      userEmail: tokens.userEmail ?? email,
    );

    return tokens;
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.clearAll();
  }
}