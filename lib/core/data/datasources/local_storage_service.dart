import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:sentry_ghana/core/constants/app_constants.dart';
import 'package:sentry_ghana/core/data/models/user_model.dart';

class LocalStorageService {
  // Initialize Hive
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<dynamic>(AppConstants.authBox);
    await Hive.openBox<dynamic>(AppConstants.userBox);
  }

  // Auth Box
  static final Box<dynamic> _authBox = Hive.box(AppConstants.authBox);

  // User Box
  static final Box<dynamic> _userBox = Hive.box(AppConstants.userBox);

  // Auth Keys
  static const String accessTokenKey = 'accessToken';
  static const String refreshTokenKey = 'refreshToken';
  static const String isAuthenticatedKey = 'isAuthenticated';

  // User Keys
  static const String userKey = 'user';

  // Auth Methods
  Future<void> saveAccessToken(String token) async {
    await _authBox.put(accessTokenKey, token);
  }

  String? getAccessToken() {
    final token = _authBox.get(accessTokenKey);
    return token as String?;
  }

  Future<void> saveRefreshToken(String token) async {
    await _authBox.put(refreshTokenKey, token);
  }

  String? getRefreshToken() {
    final token = _authBox.get(refreshTokenKey);
    return token as String?;
  }

  Future<void> setAuthenticated(bool value) async {
    await _authBox.put(isAuthenticatedKey, value);
  }

  bool isAuthenticated() {
    final value = _authBox.get(isAuthenticatedKey, defaultValue: false);
    return value as bool;
  }

  // User Methods
  Future<void> saveUser(UserModel user) async {
    await _userBox.put(userKey, jsonEncode(user.toJson()));
  }

  UserModel? getUser() {
    final userJson = _userBox.get(userKey);
    if (userJson == null) return null;

    try {
      final jsonString = userJson as String;
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      return UserModel.fromJson(jsonMap);
    } catch (e) {
      return null;
    }
  }

  // Clear Methods
  Future<void> clearAuthData() async {
    await _authBox.clear();
  }

  Future<void> clearUserData() async {
    await _userBox.clear();
  }

  Future<void> clearAllData() async {
    await clearAuthData();
    await clearUserData();
  }
}
