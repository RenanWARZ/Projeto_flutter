import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Expanded(
            flex: 5,
            child: Container(width: double.infinity, color: Colors.black,
            child: Padding(
              padding: const EdgeInsets.all(28.0),
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Image.network(
                  fit: BoxFit.fill,"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRe3gm_rWvoTezC_ogldr1bs6RJ96DGZO_JwA&s"),
              ),
            ),),
          ),

          Expanded(
            flex: 9,
            child: Container(width: double.infinity, color: Colors.orange,
            child: Column(
              children: [
                ListTile(title: Text("Home"), onTap: () => Navigator.of(context).pushReplacementNamed('/home'),),
                ListTile(title: Text("Perfil"), onTap: () => Navigator.of(context).pushReplacementNamed('/perfil'),),
                Spacer(),
                ListTile(title: Text("Sair"), onTap: () => SystemNavigator.pop(),),
              ],
            )),
          ),
        ],
      ),
    );
  }
}
