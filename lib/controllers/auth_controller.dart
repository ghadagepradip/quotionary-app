import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';

class AuthController extends GetxController {
  final StorageService _storage = StorageService();

  var isLoading = false.obs;
  var currentUser = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    _checkLoggedInUser();
  }

  void _checkLoggedInUser() {
    var user = _storage.getUser();
    if (user != null) {
      currentUser.value = user;
    }
  }

  bool get isLoggedIn => currentUser.value != null;

  Future<void> register(String phone, String pass, String confirmPass) async {
    if (phone.isEmpty || pass.isEmpty || confirmPass.isEmpty) {
      Get.snackbar('Error', 'All fields are required');
      return;
    }

    if (phone.length < 10) {
      Get.snackbar('Error', 'Enter a valid phone number');
      return;
    }

    if (pass.length < 6) {
      Get.snackbar('Error', 'Password must be atleast 6 characters');
      return;
    }

    if (pass != confirmPass) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    isLoading.value = true;

    try {
      UserModel newUser = UserModel(phone: phone, password: pass);
      await _storage.registerUser(newUser);

      Get.snackbar('Success', 'Account created successfully!');
      
      await Future.delayed(const Duration(milliseconds: 500));
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar('Error', e.toString().replaceAll('Exception: ', ''));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login(String phone, String password) async {
    if (phone.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Please fill in all fields');
      return;
    }

    isLoading.value = true;

    try {
      // simulate network delay
      await Future.delayed(const Duration(milliseconds: 800));

      bool isValid = _storage.validateLogin(phone, password);
      if (!isValid) {
        Get.snackbar('Error', 'Invalid phone or password');
        return;
      }

      UserModel user = UserModel(phone: phone, password: password);
      await _storage.saveUser(user);
      currentUser.value = user;

      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong. Try again.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _storage.clearUser();
    currentUser.value = null;
    Get.offAllNamed('/login');
  }
}
