import 'package:flutter/material.dart';
import 'package:navbar_application/navbar_screen.dart';
import 'package:navbar_application/perfil_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Projeto Flutter',
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/home',
      debugShowCheckedModeBanner: false,
      routes: {
        '/home': (context) => NavbarScreen(),
        '/perfil': (context) => PerfilScreen(),
      },
    );
  }
}