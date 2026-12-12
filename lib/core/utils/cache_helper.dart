import 'package:shared_preferences/shared_preferences.dart';

abstract final class CacheHelper {
  static late final SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setData<T>(String key, T value) async {
    switch (value) {
      case String():
        await _prefs.setString(key, value);
      case int():
        await _prefs.setInt(key, value);
      case bool():
        await _prefs.setBool(key, value);
      case double():
        await _prefs.setDouble(key, value);
      default:
        throw UnimplementedError('Unsupported type: ${value.runtimeType}');
    }
  }

  static String? getString(String key) => _prefs.getString(key);

  static int? getInt(String key) => _prefs.getInt(key);

  static bool? getBool(String key) => _prefs.getBool(key);

  static double? getDouble(String key) => _prefs.getDouble(key);

  static Future<void> remove(String key) async => await _prefs.remove(key);
  
  static Future<void> clear() async => await _prefs.clear();
}
