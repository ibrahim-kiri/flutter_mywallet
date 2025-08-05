import 'package:flutter/material.dart';
import 'package:mywallet/classes/homecontent.dart';
import 'package:mywallet/screens/splashscreen.dart';

void main() async {
  runApp(const MyWallet());
}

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
