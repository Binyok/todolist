import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// URL server API
const String baseUrl = "http://localhost:3000";  // Ganti dengan URL API Anda jika diperlukan

class ApiService {
  // Fungsi untuk login
  Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      // Jika login berhasil, simpan token JWT di shared_preferences
      final data = jsonDecode(response.body);
      String token = data['token'];
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);

      return {'success': true, 'message': 'Login successful', 'token': token};
    } else {
      // Jika login gagal
      return {'success': false, 'message': 'Invalid username or password'};
    }
  }

  // Fungsi untuk registrasi
  Future<Map<String, dynamic>> register(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 201) {
      return {'success': true, 'message': 'Registration successful'};
    } else {
      return {'success': false, 'message': 'Error during registration'};
    }
  }

  // Fungsi untuk menambah tugas
  Future<Map<String, dynamic>> addTask(String title, String description, String dueDate, String status) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token == null) {
      return {'success': false, 'message': 'User not logged in'};
    }

    final response = await http.post(
      Uri.parse('$baseUrl/tasks'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',  // Menyertakan token JWT dalam header
      },
      body: jsonEncode({
        'title': title,
        'description': description,
        'due_date': dueDate,
        'status': status,
      }),
    );

    if (response.statusCode == 201) {
      return {'success': true, 'message': 'Task added successfully'};
    } else {
      return {'success': false, 'message': 'Failed to add task'};
    }
  }
}
