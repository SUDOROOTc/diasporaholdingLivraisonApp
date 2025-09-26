import 'package:flutter/material.dart';

class ClientPage extends StatefulWidget {
  final String nom; // Nom de l'utilisateur connecté
  const ClientPage({super.key, required this.nom});

  @override
  State<ClientPage> createState() => _ClientPageState();
}

class _ClientPageState extends State<ClientPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Espace Client')),
      body: Center(
        child: Text(
          'Bienvenue, ${widget.nom}!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
