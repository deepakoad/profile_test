import '../models/user_model.dart';
import '../services/local_storage_service.dart';
import '../services/pincode_service.dart';

class EditProfileViewModel {
  final LocalStorageService _storage = LocalStorageService();
  final PincodeService _pinService = PincodeService();

  Future<UserModel?> load() => _storage.getUser();

  Future<String?> searchPincode(String pincode) async {
    return await _pinService.fetchAddress(pincode);
  }

  Future<void> updateUser(UserModel user) async {
    await _storage.saveUser(user);
  }
}
