import 'package:flutter/material.dart';
import 'package:mywallet/classes/homecontent.dart';

// HomePage widget represents the main screen of the app with a bottom navigation bar
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() =>
      _HomePageState(); // Creates the state for the HomePage widget
}

// State class for the HomePage widget
class _HomePageState extends State<HomePage> {
  int currentIndex = 0; // Index to track the current selected tab
  final List<Widget> _pages = [
    const Homecontent(), // Home content screen.
  ];

  // Define colors from your Login & Signup screens
  final Color primaryColor = const Color(0xFF4A90E2);
  final Color backgroundColor = const Color(0xFFF5F7FA);
  final Color bottomNavSelectedColor = const Color(0xFF4A90E2);
  final Color bottomNavUnselectedColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Pocket Wallet',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 3,
      ),
      body: _pages[currentIndex], // Displays the current selected page.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (int index) {
          setState(() {
            currentIndex =
                index; // Updates the state to reflect the new selected tab.
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mail),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        selectedItemColor: bottomNavSelectedColor,
        unselectedItemColor: bottomNavUnselectedColor,
        backgroundColor: Colors.white,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
