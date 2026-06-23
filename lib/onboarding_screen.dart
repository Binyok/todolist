import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatelessWidget {
  final PageController _controller = PageController();

  OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        children: [
          OnboardingPage(
            icon: Icons.list_alt,
            title: 'to do list',
            description:
                'Aplikasi ini dapat membantu anda untuk mengatur kegiatan sehari-hari',
            showButton: false,
          ),
          OnboardingPage(
            imagePath: 'gambar/go.png',
            description: 'Ayo masuk dan buat hidupmu lebih produktif!',
            buttonText: 'Masuk',
            onButtonPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
            showButton: true,
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        height: 60,
        child: Center(
          child: SmoothPageIndicator(
            controller: _controller,
            count: 2,
            effect: const WormEffect(
              dotHeight: 8.0,
              dotWidth: 8.0,
              activeDotColor: Colors.blue,
            ),
          ),
        ),
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final IconData? icon;
  final String? imagePath;
  final String title;
  final String description;
  final String? buttonText;
  final VoidCallback? onButtonPressed;
  final bool showButton;

  const OnboardingPage({super.key, 
    this.icon,
    this.imagePath,
    this.title = '',
    required this.description,
    this.buttonText,
    this.onButtonPressed,
    this.showButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null)
            Icon(icon, size: 100, color: Colors.blue)
          else if (imagePath != null)
            Image.asset(imagePath!, height: 100, width: 100),
          const SizedBox(height: 20),
          if (title.isNotEmpty)
            Text(
              title,
              style: const TextStyle(
                fontSize: 24, 
                color: Colors.blue, 
                fontFamily: 'Poppins',
              ),
            ),
          const SizedBox(height: 20),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Poppins', // Menambahkan font pada semua teks
            ),
          ),
          const SizedBox(height: 20),
          if (showButton)
            ElevatedButton(
              onPressed: onButtonPressed,
              child: Text(
                buttonText!,
                style: const TextStyle(fontFamily: 'Poppins'), // Menambahkan font pada button text
              ),
            ),
        ],
      ),
    );
  }
}
