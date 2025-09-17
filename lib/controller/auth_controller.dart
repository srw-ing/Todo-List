import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _keyIsLogIn = 'is_log_in';
  static const String _keyUserData = 'user_data';

  static Future<bool> isLogIn() async {
    final preference = await SharedPreferences.getInstance();
    return preference.getBool(_keyIsLogIn) ?? false;
  }

  static Future<Map<String, dynamic>?> getUserData() async {
    final preference = await SharedPreferences.getInstance();
    final userDataString = preference.getString(_keyUserData);
    if (userDataString != null) {
      return jsonDecode(userDataString);
    }
    return null;
  }

  static Future<void> saveUserSession(Map<String, dynamic> userData) async {
    final preference = await SharedPreferences.getInstance();
    await preference.setBool(_keyIsLogIn, true);
    await preference.setString(_keyUserData, jsonEncode(userData));
  }

  static Future<void> clearUserSession() async {
    final preference = await SharedPreferences.getInstance();
    await preference.remove(_keyIsLogIn);
    await preference.remove(_keyUserData);
  }
}
