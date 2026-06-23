import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 255, 255, 255), Color.fromARGB(255, 255, 255, 255)], // Warna latar belakang
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: ClipOval(
            child: Container(
              width: 300.0, // Ukuran bulat
              height: 300.0, // Ukuran bulat
              color: const Color.fromARGB(255, 255, 255, 255), // Warna latar belakang untuk gambar transparan
              child: FittedBox(
                fit: BoxFit.cover, // Mengisi oval dengan gambar
                child: Image.asset(
                  'gambar/logo1.png', // Ganti dengan path logo Anda
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
