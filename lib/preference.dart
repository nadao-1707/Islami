import 'package:shared_preferences/shared_preferences.dart';

class Preference {
  static late final SharedPreferences prefs;

  static init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static write(String key, value) async {
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is List<String>) {
      await prefs.setStringList(key, value);
    }
  }

  static T? read<T>(String key) {
    dynamic data;
    if (T == bool) {
      data = prefs.getBool(key);
    } else if (T == List<String>) {
      data = prefs.getStringList(key);
    }
    return data as T?;
  }
}
