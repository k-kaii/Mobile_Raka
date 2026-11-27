import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String _namaPengguna = '';

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  String get namaPengguna => _namaPengguna;

  static const String _themKey = 'them_key';
  static const String _namaKey = 'nama_key';

  ThemeProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    final isDark = prefs.getBool(_themKey) ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    _namaPengguna = prefs.getString(_namaKey) ?? '';

    notifyListeners();
  }

  Future<void> toggelTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themKey, isOn);
  }

  Future<void> simpanNama(String nama) async {
    _namaPengguna = nama;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_namaKey, nama);
  }
}