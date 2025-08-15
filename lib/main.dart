import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mywallet/classes/homecontent.dart';
import 'package:mywallet/firebase_options.dart';
import 'package:mywallet/screens/splashscreen.dart';

void main() async {
  // Initialize Firebase before running the app
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyWallet());
}

// Root widget for the app
class MyWallet extends StatelessWidget {
  const MyWallet({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pocket Wallet',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const Splashscreen(),
        '/home': (context) => const Homecontent(),
      },
    );
  }
}
