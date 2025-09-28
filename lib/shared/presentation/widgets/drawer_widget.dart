import 'package:app_cambioseguro/config/route.dart';
import 'package:app_cambioseguro/core/constants/colors.dart';
import 'package:flutter/material.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  void _onSelectPage(int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, Routes.cotizacion);    
        break;
      default:
        Navigator.pushReplacementNamed(context, Routes.article);
    }
    
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(            
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Kcolors.kPrimaryColors),
            child: Text("Menú", style: TextStyle(color: Colors.white)),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Cotizador"),
            onTap: () => _onSelectPage(0),
          ),
          ListTile(
            leading: const Icon(Icons.article),
            title: const Text("Artículos"),
            onTap: () => _onSelectPage(1),
          ),
        ],
      ),
    );
  }
}