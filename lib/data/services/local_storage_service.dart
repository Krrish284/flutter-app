import 'package:hive_flutter/hive_flutter.dart';
import '../models/user.dart';

class LocalStorageService {
  static const String userBoxName = 'user_box';
  static const String settingsBoxName = 'settings_box';
  static const String userKey = 'current_user';

  Box<User> get _userBox => Hive.box<User>(userBoxName);
  Box get _settingsBox => Hive.box(settingsBoxName);

  Future<void> saveUser(User user) async {
    await _userBox.put(userKey, user);
  }

  User? getUser() {
    return _userBox.get(userKey);
  }

  Future<void> clearUser() async {
    await _userBox.delete(userKey);
  }

  Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  T? getSetting<T>(String key, {T? defaultValue}) {
    return _settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  Future<void> clearAll() async {
    await _userBox.clear();
    await _settingsBox.clear();
  }
}