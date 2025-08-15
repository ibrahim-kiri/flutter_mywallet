import 'package:flutter/material.dart';
import 'package:mywallet/screens/pages/register.dart';

// Splashscreen widget represents the splash screen of the app.
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  _SplashscreenState createState() =>
      _SplashscreenState(); // Create the state for the Splashscreen widget.
}

// State class for the Splashscreen widget.
class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.blue.shade900,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _topImageSection(), // Displays the top image section.

            const SizedBox(height: 24),

            _middleScreenText(), // Displays the middle text section.

            const SizedBox(height: 32),

            _splashButton(context), // Displays the "Get started" button.
          ],
        ),
      ),
    );
  }
}

// Top Image Section
Widget _topImageSection() {
  return Container(
    padding: const EdgeInsets.all(16.0),
    child: Center(
      child: Image.asset(
        "assets/images/bank_wallet.png",
        width: 200,
        height: 200,
      ),
    ),
  );
}

// Middle Screen Text Section
Widget _middleScreenText() {
  return const Column(
    children: [
      Text(
        "Pocket Wallet",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      SizedBox(height: 10),
      Text(
        "Your secure digital wallet for easy transactions",
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          color: Colors.white70,
        ),
      ),
    ],
  );
}

// Splash Button Section
Widget _splashButton(BuildContext context) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.orangeAccent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
    ),
    onPressed: () {
      // Action to perform when the button is pressed.
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SignUpPage()),
      );
    },
    child: const Text(
      "Get Started",
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );
}
