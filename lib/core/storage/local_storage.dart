import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  final SharedPreferences _prefs;

  LocalStorage(this._prefs);

  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserToken = 'user_token';
  static const String _keyUserProfile = 'user_profile';
  static const String _keyRememberMe = 'remember_me';
  static const String _keyBookings = 'saved_bookings';

  bool get isLoggedIn => _prefs.getBool(_keyIsLoggedIn) ?? false;
  
  Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool(_keyIsLoggedIn, value);
  }

  String get token => _prefs.getString(_keyUserToken) ?? '';

  Future<void> setToken(String value) async {
    await _prefs.setString(_keyUserToken, value);
  }

  bool get rememberMe => _prefs.getBool(_keyRememberMe) ?? false;

  Future<void> setRememberMe(bool value) async {
    await _prefs.setBool(_keyRememberMe, value);
  }

  Map<String, dynamic>? getUserProfile() {
    final rawJson = _prefs.getString(_keyUserProfile);
    if (rawJson == null) return null;
    try {
      return jsonDecode(rawJson) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<void> setUserProfile(Map<String, dynamic> profileJson) async {
    await _prefs.setString(_keyUserProfile, jsonEncode(profileJson));
  }

  Future<void> clearSession() async {
    // Keep rememberMe but clear session details if rememberMe is false, else keep profile
    if (!rememberMe) {
      await _prefs.remove(_keyIsLoggedIn);
      await _prefs.remove(_keyUserToken);
      await _prefs.remove(_keyUserProfile);
    } else {
      await _prefs.setBool(_keyIsLoggedIn, false);
      await _prefs.remove(_keyUserToken);
    }
  }

  List<String> getBookingsJson() {
    return _prefs.getStringList(_keyBookings) ?? [];
  }

  Future<void> saveBookingsJson(List<String> bookings) async {
    await _prefs.setStringList(_keyBookings, bookings);
  }
}
