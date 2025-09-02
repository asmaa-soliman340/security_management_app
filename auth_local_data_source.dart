import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/user_entity.dart';

abstract class AuthLocalDataSource {
  Future<UserEntity?> getCachedUser();
  Future<void> cacheUser(UserEntity user);
  Future<String?> getCachedToken();
  Future<void> cacheToken(String token);
  Future<void> clearAuthData();
  Future<String?> getSelectedGate();
  Future<void> setSelectedGate(String gateId);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<UserEntity?> getCachedUser() async {
    try {
      final userJson = sharedPreferences.getString(AppConstants.userDataKey);
      if (userJson != null) {
        final userMap = json.decode(userJson) as Map<String, dynamic>;
        return UserEntity.fromJson(userMap);
      }
      return null;
    } catch (e) {
      throw CacheException('Failed to get cached user: ${e.toString()}');
    }
  }

  @override
  Future<void> cacheUser(UserEntity user) async {
    try {
      final userJson = json.encode(user.toJson());
      await sharedPreferences.setString(AppConstants.userDataKey, userJson);
    } catch (e) {
      throw CacheException('Failed to cache user: ${e.toString()}');
    }
  }

  @override
  Future<String?> getCachedToken() async {
    try {
      return sharedPreferences.getString(AppConstants.authTokenKey);
    } catch (e) {
      throw CacheException('Failed to get cached token: ${e.toString()}');
    }
  }

  @override
  Future<void> cacheToken(String token) async {
    try {
      await sharedPreferences.setString(AppConstants.authTokenKey, token);
    } catch (e) {
      throw CacheException('Failed to cache token: ${e.toString()}');
    }
  }

  @override
  Future<void> clearAuthData() async {
    try {
      await Future.wait([
        sharedPreferences.remove(AppConstants.authTokenKey),
        sharedPreferences.remove(AppConstants.userDataKey),
        sharedPreferences.remove(AppConstants.selectedGateKey),
      ]);
    } catch (e) {
      throw CacheException('Failed to clear auth data: ${e.toString()}');
    }
  }

  @override
  Future<String?> getSelectedGate() async {
    try {
      return sharedPreferences.getString(AppConstants.selectedGateKey);
    } catch (e) {
      throw CacheException('Failed to get selected gate: ${e.toString()}');
    }
  }

  @override
  Future<void> setSelectedGate(String gateId) async {
    try {
      await sharedPreferences.setString(AppConstants.selectedGateKey, gateId);
    } catch (e) {
      throw CacheException('Failed to set selected gate: ${e.toString()}');
    }
  }
}

