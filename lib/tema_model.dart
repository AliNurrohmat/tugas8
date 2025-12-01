import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Tema extends ChangeNotifier {
  ThemeMode _tema = ThemeMode.light; // nilai tema saat ini
  ThemeMode get tema => _tema; // getter tema

  String _namaPengguna = ""; // Menyimpan nama pengguna
  String get namaPengguna => _namaPengguna;

  bool get temaGelap => _tema == ThemeMode.dark;

  Tema() {
    loadTema();
    loadNamaPengguna();
  }

  // Mengubah tema dan menyimpan ke SharedPreferences
  void saklar(bool x) async {
    _tema = x ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final pref = await SharedPreferences.getInstance();
    pref.setBool("TemaHp", x);
  }

  // Load tema dari SharedPreferences
  void loadTema() async {
    final pref = await SharedPreferences.getInstance();
    final isDark = pref.getBool("TemaHp") ?? false;

    _tema = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  // Menyimpan nama pengguna
  void simpanNama(String nama) async {
    _namaPengguna = nama;
    notifyListeners();

    final pref = await SharedPreferences.getInstance();
    pref.setString("NamaUser", nama);
  }

  // Load nama pengguna saat aplikasi dibuka
  void loadNamaPengguna() async {
    final pref = await SharedPreferences.getInstance();
    _namaPengguna = pref.getString("NamaUser") ?? "";
    notifyListeners();
  }
}
