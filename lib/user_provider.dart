import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  static const String _usernameKey = 'username_key';

  String _username = "";

  String get username => _username;

  UserProvider() {
    _loadUsername();
  }

  void _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    _username = prefs.getString(_usernameKey) ?? "";
    notifyListeners();
  }

  void saveUsername(String name) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_usernameKey, name);

    _username = name;
    notifyListeners();
  }
}
