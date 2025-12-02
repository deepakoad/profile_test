import '../services/local_storage_service.dart';
import '../models/user_model.dart';

class ProfileViewModel {
  final LocalStorageService _storage = LocalStorageService();

  Future<UserModel?> loadUser() => _storage.getUser();
  Future<void> logout() => _storage.clearUser();
}
