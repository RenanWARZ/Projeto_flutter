import 'package:flutter/material.dart';
import 'package:navbar_application/navbar.dart';

class PerfilScreen extends StatefulWidget {
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  int indicePagina = 0;
  List<Widget> telas = [
    Container(color: Colors.blueAccent),
    Container(color: Colors.deepOrange),
    Container(color: Colors.green),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Navbar(),
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.black,
        title: Center(child: Text("Perfil")),
      ),
      
      body: telas[indicePagina],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indicePagina,
        onTap: (value) {
          setState(() {
            indicePagina = value;
          });
        },

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
          BottomNavigationBarItem(icon: Icon(Icons.mail), label: "Mail"),
        ],
      ),
    );
  }
}
