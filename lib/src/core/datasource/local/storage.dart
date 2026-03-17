import 'package:shared_preferences/shared_preferences.dart';
import '../../../common/extension/optional_x.dart';

class AppStorageKeys {
  static const lang = 'lang';
  static const isFirstTimeOnApp = 'is_first_time_on_app';
}

class AppStorage {
  static late final SharedPreferences _prefs;

  static setup() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static T? _get<T>(String key) => _prefs.get(key).asOrNull<T>();

  static Future<void> _set<T>(String key, T? val,) {
    if (val is bool) {
      return _prefs.setBool(key, val);
    }
    if (val is double) {
      return _prefs.setDouble(key, val);
    }
    if (val is int) {
      return  _prefs.setInt(key, val);
    }
    if (val is String) {
      return _prefs.setString(key, val);
    }
    if (val is List<String>) {
      return  _prefs.setStringList(key, val);
    }
    throw Exception('Type not supported!');
  }

  static String? get lang => _get(AppStorageKeys.lang);

  static Future setLang(String? val) => _set(AppStorageKeys.lang, val);

  static bool get isFirstTimeOnApp => _get(AppStorageKeys.isFirstTimeOnApp) ?? true;
  static Future setFirstTimeOnApp(bool? val) => _set(AppStorageKeys.isFirstTimeOnApp, val);
  
}
