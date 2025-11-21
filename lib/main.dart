import 'package:flutter/material.dart';
import 'package:latihan/isi/dashboard.dart';
import 'package:latihan/isi/news.dart';
import 'package:latihan/isi/profile.dart';
import 'package:latihan/isi/splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/splashscreen',

      routes: {
        '/splashscreen': (context) => const SplashView(),
        '/home': (context) => const Dashboard(),
        '/news': (context) => const Berita(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}