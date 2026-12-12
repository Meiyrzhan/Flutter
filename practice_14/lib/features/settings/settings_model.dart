import 'package:flutter/foundation.dart';
import '../../core/env.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel(
    this._prefs, {
    required this.dark,
    this.city,
    this.avatar,
    String? developerHost,
  }) : _developerHost = developerHost;
  final SharedPreferencesAsync _prefs;
  bool dark;
  String? city;
  String? avatar;
  String? _developerHost;

  String get apiHost => kDebugMode ? _developerHost ?? Env.host : Env.host;

  Future<void> setDeveloperHost(String? value) async {
    if (!kDebugMode) return;
    if (value == null) {
      await _prefs.remove('developerHost');
    } else {
      await _prefs.setString('developerHost', value);
    }
    _developerHost = value;
    notifyListeners();
  }

  Future<void> setDark(bool value) async {
    dark = value;
    notifyListeners();
    await _prefs.setBool('darkMode', value);
  }

  Future<void> setCity(String? value) async {
    city = value;
    notifyListeners();
    if (value == null) {
      await _prefs.remove('cityFilter');
    } else {
      await _prefs.setString('cityFilter', value);
    }
  }

  Future<void> setAvatar(String path) async {
    avatar = path;
    notifyListeners();
    await _prefs.setString('avatarPath', path);
  }
}
