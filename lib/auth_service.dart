import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService with ChangeNotifier {
  // URL API untuk login dan registrasi
  final String loginUrl = "http://localhost:3000/login"; // Ganti dengan URL API login Anda
  final String registerUrl = "http://localhost:3000/register"; // Ganti dengan URL API registrasi Anda

  // Fungsi login
  Future<void> login(String username, String password) async {
    try {
      // Mengirim permintaan login ke API
      final response = await http.post(
        Uri.parse(loginUrl),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
        body: jsonEncode(<String, String>{
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        // Login berhasil
        final data = jsonDecode(response.body);
        String token = data['token']; // Ambil token dari response

        // Simpan token JWT ke shared preferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);

        // Beri tahu bahwa login berhasil dan lakukan navigasi
        notifyListeners();
      } else {
        // Jika login gagal, tampilkan pesan error
        final errorData = jsonDecode(response.body);
        throw Exception('Login gagal: ${errorData['message']}');
      }
    } catch (error) {
      // Menangani error di sini
      rethrow; // Menyebarkan error untuk ditangani lebih lanjut
    }
  }

  // Fungsi untuk registrasi
  Future<void> register(String username, String password) async {
    try {
      // Mengirim permintaan HTTP POST ke backend untuk registrasi
      final response = await http.post(
        Uri.parse(registerUrl),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
        body: jsonEncode(<String, String>{
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 201) {
        // Registrasi berhasil
        final data = jsonDecode(response.body);
        String token = data['token']; // Ambil token dari response jika ada

        // Simpan token JWT ke shared preferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);

        // Menyampaikan perubahan status
        notifyListeners();
      } else {
        // Jika registrasi gagal, tampilkan pesan error
        final errorData = jsonDecode(response.body);
        throw Exception('Registrasi gagal: ${errorData['message']}');
      }
    } catch (error) {
      // Menangani error di sini
      rethrow; // Menyebarkan error untuk ditangani lebih lanjut
    }
  }

  // Fungsi untuk cek apakah sudah login
  Future<bool> isLoggedIn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    return token != null; // Jika ada token berarti sudah login
  }

  // Fungsi untuk logout
  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('token'); // Hapus token
    notifyListeners(); // Notifikasi perubahan status
  }
}
