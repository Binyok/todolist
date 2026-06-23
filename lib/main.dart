import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/register_screen.dart';
import 'package:provider/provider.dart';
import 'auth_service.dart';
import 'task_list_screen.dart';
import 'onboarding_screen.dart';
import 'login_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthService(),
      child: MaterialApp(
        title: 'Task Manager',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
        routes: {
          '/home': (context) => TaskListScreen(),
          '/onboarding': (context) => OnboardingScreen(),
          '/login': (context) => LoginScreen(),
          '/register': (context) => RegisterScreen(),
        },
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      // Redirect to onboarding screen after 3 seconds
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.white], // Gradient colors
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: ClipOval(
            child: Container(
              width: 300.0, // Ukuran bulat
              height: 300.0, // Ukuran bulat
              color: Colors.white, // Warna latar belakang agar lebih terlihat jika gambar transparan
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