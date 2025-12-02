import '../services/local_storage_service.dart';
import '../models/user_model.dart';

class LoginViewModel {
  final LocalStorageService _storage = LocalStorageService();

  Future<bool> login(String username, String password) async {
    final user = await _storage.getUser();
    if (user == null) return false;
    return username == user.username && password == user.password;
  }
}
