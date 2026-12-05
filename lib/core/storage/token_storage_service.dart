import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:week6_api_app/core/constants/storage_keys.dart';

class TokenStorageService extends GetxService {
  final GetStorage _box = GetStorage();

  String? get accessToken => _box.read<String>(StorageKeys.accessToken);
  String? get refreshToken => _box.read<String>(StorageKeys.refreshToken);
  String? get userEmail => _box.read<String>(StorageKeys.userEmail);

  bool get hasToken => accessToken != null && accessToken!.trim().isNotEmpty;

  Future<void> saveAuthData({
    required String accessToken,
    String? refreshToken,
    String? userEmail,
  }) async {
    await _box.write(StorageKeys.accessToken, accessToken);
    if (refreshToken != null && refreshToken.isNotEmpty) {
      await _box.write(StorageKeys.refreshToken, refreshToken);
    }
    if (userEmail != null && userEmail.isNotEmpty) {
      await _box.write(StorageKeys.userEmail, userEmail);
    }
  }

  Future<void> clearAll() async {
    await _box.remove(StorageKeys.accessToken);
    await _box.remove(StorageKeys.refreshToken);
    await _box.remove(StorageKeys.userEmail);
  }
}