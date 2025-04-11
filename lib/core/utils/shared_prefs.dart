import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesKey {
  static const String keyUserId = 'userId';
  static const String keyDeviceId = 'deviceCode';
  static const String keyClockInCode = 'clockInCode';
  static const String keyDeviceActivated = 'clockInCode';

  static const String organizationId = 'organizationId';
  static const String deviceCode = 'deviceCode';
  static const String clockInUserName = 'clockInUserName';
  static const String clockInUserId = 'clockInUserId';

}

class PreferenceManager {
  PreferenceManager._();

  static late SharedPreferences _prefs;

  static Future<SharedPreferences> init() async =>
      _prefs = await SharedPreferences.getInstance();

  static Future<bool> setBool(String key, value) async {
    assert(value != null, 'value passed was null!');
    return _prefs.setBool(key, value);
  }

  static Future<bool> setDouble(String key, double value)  =>
      _prefs.setDouble(key, value);

  static Future<bool> setInt(String key, int value)  =>
      _prefs.setInt(key, value);

  static Future<bool> setString(String key, String value)  =>
      _prefs.setString(key, value);

  static Future<bool> setStringList(String key, List<String> value)  =>
      _prefs.setStringList(key, value);

  static Future setJsonData(String key, Map<String, dynamic> jsonMap) async {
    await _prefs.setString(key, json.encode(jsonMap));
  }

  static bool getBool(String key) => _prefs.getBool(key) ?? false;

  static double? getDouble(String key) => _prefs.getDouble(key);

  static int? getInt(String key) => _prefs.getInt(key);

  static String? getString(String key) => _prefs.getString(key);

  static List<String>? getStringList(String key) => _prefs.getStringList(key);

  static Future<Map<String, dynamic>> readJson(String key) async {
    Map<String, dynamic> map = json.decode(_prefs.getString(key) ?? "");
    return map;
  }

  static Future<bool> remove(String key) async => _prefs.remove(key);

  static Future<bool> clear() async => _prefs.clear();

  static Future<bool> contains({required String key}) async =>
      _prefs.containsKey(key);

  static  clearAllPref()  {
    _prefs.clear();
  }

  static Future clearPref(String key) async {
    _prefs.remove(key);
  }
}