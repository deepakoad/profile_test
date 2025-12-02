import '../models/user_model.dart';
import '../services/local_storage_service.dart';

class SignUpViewModel {
  final LocalStorageService _storage = LocalStorageService();

  Future<void> register(UserModel user) async {
    // log to console
    // ignore: avoid_print
    print('SIGNUP: ${user.toJson()}');
    await _storage.saveUser(user);
  }
}
