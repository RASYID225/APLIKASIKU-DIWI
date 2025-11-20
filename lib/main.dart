import 'package:aplikasiku_dewe/Views/Home_Page.dart';
import 'package:aplikasiku_dewe/Views/Mobil_View.dart';
import 'package:aplikasiku_dewe/Views/Profile_Owner.dart';
import 'package:aplikasiku_dewe/Widgets/Navbar.dart';
import 'package:aplikasiku_dewe/Widgets/Splash_Screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/splashScreen',
      routes: {
        '/splashScreen': (context) => SplashScreen(),
        '/homepage': (context) => HomePage(),
        '/mobil': (context) => MobilView(),
        '/profileOwner': (context) => ProfileOwner(),
      },
    );
  }
}
