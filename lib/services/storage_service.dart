import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_constants.dart';
import '../models/user_model.dart';

class StorageService extends GetxService {
  static StorageService get to => Get.find();
  
  late SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  Future<void> saveUserData(UserModel user) async {
    await _prefs.setString(AppConstants.tokenKey, user.token);
    await _prefs.setString(AppConstants.userDataKey, json.encode(user.toJson()));
  }

  Future<UserModel?> getUserData() async {
    final userDataString = _prefs.getString(AppConstants.userDataKey);
    if (userDataString != null) {
      final Map<String, dynamic> userData = json.decode(userDataString);
      return UserModel.fromJson(userData);
    }
    return null;
  }

  String? getToken() {
    return _prefs.getString(AppConstants.tokenKey);
  }

  Future<void> clearUserData() async {
    await _prefs.remove(AppConstants.tokenKey);
    await _prefs.remove(AppConstants.userDataKey);
  }

  Future<bool> isLoggedIn() async {
    return _prefs.containsKey(AppConstants.tokenKey);
  }
}