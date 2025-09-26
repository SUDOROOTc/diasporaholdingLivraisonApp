import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // ✅ ajout
import 'pages/inscription.dart';
import 'pages/connexion.dart';

/// ⚡ Paramètres Supabase
const supabaseUrl = 'https://dylqhxfdonvqpehpohsq.supabase.co';
const anonKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImR5bHFoeGZkb252cXBlaHBvaHNxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc5ODAzMjAsImV4cCI6MjA3MzU1NjMyMH0.5DkCsUDF4MIJkYoUEvYBXJxkzcZkLn1MK-3cY0nPdCY';

final supabase = Supabase.instance.client;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: supabaseUrl, anonKey: anonKey);
  runApp(DiasporaLivraisonApp());
}

class DiasporaLivraisonApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diaspora Livraison',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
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
      backgroundColor: Colors.white, // ✅ fond clair
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
        title: Text(
          "Diaspora Holdings",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: FaIcon(
              FontAwesomeIcons.globe,
              color: Colors.black87,
            ), // 🌐 globe
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InscriptionPage()),
              );
            },
          ),
        ],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            /// ✅ Image au centre (50-60% hauteur)
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.5,
              child: Image.asset('assets/fourgon.png', fit: BoxFit.cover),
            ),

            SizedBox(height: 20),

            /// ✅ Texte principal
            Text(
              "Bienvenue sur Diaspora Holding Livraison",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            /// ✅ Bouton call-to-action
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(
                  255,
                  118,
                  70,
                  21,
                ), // marron foncé
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ConnexionPage()),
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

      /// ✅ Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Color.fromARGB(255, 49, 44, 38), // actif
        unselectedItemColor: const Color.fromARGB(255, 46, 39, 39), // inactif
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/gif/commandes.gif',
              height: 30,
              width: 30,
            ), // 📦 commandes
            label: "Mes commandes",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/gif/suivi.gif',
              height: 30,
              width: 30,
            ), // 🚚 suivi
            label: "Suivi colis",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/gif/assistance.gif',
              height: 30,
              width: 30,
            ), // ❓ assistance
            label: "Assistance",
          ),
        ],
      ),
    );
  }
}
