import 'package:flutter/material.dart';
import 'pages/inscription.dart';  // ✅ Import de la page d'inscription
import 'pages/connexion.dart';  // ✅ Ajoutez cette ligne
import 'pages/client_page.dart';    // ✅ Ajouter cet import
import 'pages/livreur_page.dart';   // ✅ Ajouter cet import

void main() {
  runApp(DiasporaLivraisonApp());
}

class DiasporaLivraisonApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diaspora Livraison',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Diaspora Holdings",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.account_circle, color: Colors.black),
            onPressed: () {
              // ✅ Navigation vers l'inscription depuis l'icône de profil
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InscriptionPage()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/fourgon.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Bienvenue sur Diaspora \nHolding Livraison",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 19),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF8B4513),
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                // ✅ Navigation vers la page d'inscription depuis le bouton
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InscriptionPage()),
                );
              },
              child: Text(
                "Commander maintenant",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset('assets/gif/commandes.gif', width: 24, height: 24),
            label: "Commandes",
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/gif/suivi.gif', width: 24, height: 24),
            label: "Suivi livraison",
          ),
          BottomNavigationBarItem(
            icon: Image.asset('assets/gif/assistance.gif', width: 24, height: 24),
            label: "Assistance",
          ),
        ],
      ),
    );
  }
}

