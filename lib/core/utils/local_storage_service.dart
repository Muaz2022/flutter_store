import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class LocalStorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setLoggedIn(bool value) async {
    await _prefs?.setBool(AppConstants.isLoggedInKey, value);
  }

  static bool get isLoggedIn =>
      _prefs?.getBool(AppConstants.isLoggedInKey) ?? false;

  static Future<void> setLoginMethod(String method) async {
    await _prefs?.setString(AppConstants.loginMethodKey, method);
  }

  static String get loginMethod =>
      _prefs?.getString(AppConstants.loginMethodKey) ?? 'email';

  static Future<void> logout() async {
    await _prefs?.remove(AppConstants.isLoggedInKey);
    await _prefs?.remove(AppConstants.loginMethodKey);
    await _prefs?.remove(AppConstants.userDataKey);
  }
}
