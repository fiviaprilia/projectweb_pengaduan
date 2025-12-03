import 'package:flutter/material.dart';
import 'pages/login_choice_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistem Pengaduan Masyarakat', 
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
        ).copyWith(
          primary: const Color(0xFF0D47A1), // biru elegan
          secondary: Colors.blueAccent,
        ),
        scaffoldBackgroundColor: Colors.blue[50], // latar belakang lembut
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D47A1),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const LoginChoicePage(),
    );
  }
}
