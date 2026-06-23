import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'auth_service.dart';

class RegisterScreen extends StatelessWidget {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Register',
          style: TextStyle(fontFamily: 'Poppins'), // Menambahkan font Poppins
        ),
        backgroundColor: Colors.blue, // Menyesuaikan warna app bar
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 50,
              ),
              // Ikon yang menggantikan gambar
              Icon(
                Icons.list_alt, // Ikon yang digunakan
                size: 150, // Ukuran ikon
                color: Colors.blue, // Warna ikon
              ),
              const SizedBox(height: 80), // Memberikan jarak lebih banyak setelah ikon

              // Form input dengan background biru muda
              Container(
                decoration: BoxDecoration(
                  // Latar belakang biru muda
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    // Form input username
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        style: const TextStyle(fontFamily: 'Poppins'), // Menambahkan font Poppins
                      ),
                    ),
                    const SizedBox(height: 20), // Memberikan jarak antar input

                    // Form input password
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        controller: _passwordController,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock),
                        ),
                        obscureText: true,
                        style: const TextStyle(fontFamily: 'Poppins'), // Menambahkan font Poppins
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40), // Memberikan jarak sebelum tombol

              // Tombol register
              ElevatedButton(
                onPressed: () async {
                  try {
                    // Panggil fungsi register dari AuthService
                    await Provider.of<AuthService>(context, listen: false)
                        .register(
                      _usernameController.text,
                      _passwordController.text,
                    );
                    // Setelah registrasi berhasil, arahkan ke login screen
                    Navigator.pushReplacementNamed(context, '/login');
                  } catch (e) {
                    // Jika registrasi gagal, tampilkan pesan error
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Registrasi gagal: $e')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.blue, // Warna tombol biru
                ),
                child: const Text(
                  'Register',
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: 'Poppins',
                  ), // Menambahkan font Poppins
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
