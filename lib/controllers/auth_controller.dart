// auth_controller.dart
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final ApiService _apiService = Get.find();
  final StorageService _storageService = Get.find();

  final Rx<UserModel?> _currentUser = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  UserModel? get currentUser => _currentUser.value;
  bool get isLoggedIn => _currentUser.value != null && _currentUser.value!.token.isNotEmpty;

  @override
  void onInit() {
    _checkAuthentication();
    super.onInit();
  }

  Future<void> _checkAuthentication() async {
    try {
      print('🔍 Checking authentication...');
      final user = await _storageService.getUserData();
      final token = _storageService.getToken();
      
      print('📋 Stored User: $user');
      print('📋 Stored Token: $token');
      
      if (user != null && token != null && token.isNotEmpty) {
        _currentUser.value = user;
        _apiService.authToken = token;
        print('✅ User authenticated from storage');
      } else {
        print('❌ No valid user found in storage');
      }
    } catch (e) {
      print('❌ Error checking authentication: $e');
      await _storageService.clearUserData();
    }
  }

  Future<bool> login({
    required String userName,
    required String password,
    required int comId,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('🚀 Starting login process...');
      print('📧 Username: $userName');
      print('🔑 Password: ${'*' * password.length}');
      print('🏢 ComId: $comId');

      final user = await _apiService.login(
        userName: userName,
        password: password,
        comId: comId,
      );

      print('✅ Login API call successful');
      print('👤 Received user: ${user.userName}');
      print('🔑 Received token: ${user.token}');

      if (user.token.isEmpty) {
        throw Exception('No token received from server');
      }

      await _storageService.saveUserData(user);
      _currentUser.value = user;
      _apiService.authToken = user.token;

      isLoading.value = false;
      print('🎉 Login process completed successfully');
      return true;
    } catch (e) {
      isLoading.value = false;
      final errorMsg = e.toString().replaceAll('Exception: ', '');
      errorMessage.value = errorMsg;
      print('❌ Login failed: $errorMsg');
      return false;
    }
  }

  Future<void> logout() async {
    print('🚪 Logging out...');
    await _storageService.clearUserData();
    _currentUser.value = null;
    _apiService.authToken = null;
    Get.offAllNamed('/login');
    print('✅ Logout completed');
  }

  void clearError() {
    errorMessage.value = '';
  }
}