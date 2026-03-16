import 'package:shared_preferences/shared_preferences.dart';

/// Persists lightweight user state flags across app restarts.
class UserPreferences {
  UserPreferences._();

  static const String _keyIsNewUser = 'is_new_user';

  /// Returns `true` if the user has never completed profile setup.
  /// Defaults to `true` (new user) when no value is stored yet.
  static Future<bool> isNewUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsNewUser) ?? true;
  }

  /// Call this once the user completes profile setup.
  static Future<void> setProfileComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsNewUser, false);
  }

  /// Resets the flag back to new-user state (e.g. after sign-out).
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyIsNewUser);
  }
}

