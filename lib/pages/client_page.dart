import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';  // ✅ Nouvelle import
import 'package:latlong2/latlong.dart';        // ✅ Coordonnées
// ✅ SUPPRIMER cette ligne temporairement
// import 'package:geolocator/geolocator.dart';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/gif_icon.dart';  // ✅ Import du widget GIF

class ClientPage extends StatefulWidget {
  final String nom;
  const ClientPage({super.key, required this.nom});

  @override
  State<ClientPage> createState() => _ClientPageState();
}

class _ClientPageState extends State<ClientPage> {
  String _nom = '';


  @override
  void initState() {
    super.initState();
    _loadNom();
  }

  Future<void> _loadNom() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _nom = prefs.getString('auth_nom') ?? '');
  }

  int _currentIndex = 1; // Livraisons sélectionné (au centre) comme sur l’image

  @override
  Widget build(BuildContext context) {
    final brown = const Color(0xFF5A3A26);     // marron foncé entête
    final lightBrown = const Color(0xFFD4B693); // ✅ marron clair pour les cartes
    final cardBorder = Colors.grey.shade300;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Entête
          Container(
            padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
            color: brown,
            child: Row(
              children: [
                // Avatar
                CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage('assets/diaspora.jpeg'),
                ),
                const SizedBox(width: 12),
                // Bonjour + nom
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Bonjour,', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      Text(
                        _nom, // ← affiche le nom
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                ),
                // Actions (cloche + panier) - Remplacés par des GIFs
                GifIcon(gifPath: 'assets/notifications.png', size: 22),  // ✅ GIF au lieu d'icône
                const SizedBox(width: 12),
                GifIcon(gifPath: 'assets/panier.png', size: 22),  // ✅ GIF au lieu d'icône
              ],
            ),
          ),

          // Corps
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Nos Services',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black)),
                  const SizedBox(height: 12),
                  // Grille 2 colonnes
                  GridView.count(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.05,
                    children: [
                      ServiceCard(
                        lightBrown: lightBrown,  // ✅ Nouvelle couleur
                        cardBorder: cardBorder,
                        gifPath: 'assets/livraison-rapide.gif',
                        title: 'Livraison\nexpress',
                        subtitle: 'Moto/camion',
                        onTap: () {},
                      ),
                      ServiceCard(
                        lightBrown: lightBrown,  // ✅ Nouvelle couleur
                        cardBorder: cardBorder,
                        gifPath: 'assets/gif/suivi.gif',
                        title: 'Suivi de colis',
                        subtitle: 'Suivi GPS',
                        onTap: () {},
                      ),
                      ServiceCard(
                        lightBrown: lightBrown,  // ✅ Nouvelle couleur
                        cardBorder: cardBorder,
                        gifPath: 'assets/gif/course.gif',
                        title: 'Courses',
                        subtitle: 'Depuis le magasin',
                        onTap: () {},
                      ),
                      ServiceCard(
                        lightBrown: lightBrown,  // ✅ Nouvelle couleur
                        cardBorder: cardBorder,
                        gifPath: 'assets/gif/document.gif',
                        title: 'Documents',
                        subtitle: 'Livraison sûre',
                        onTap: () {},
                      ),
                      ServiceCard(
                        lightBrown: lightBrown,  // ✅ Nouvelle couleur
                        cardBorder: cardBorder,
                        gifPath: 'assets/voiture.png',
                        title: 'Location de\nvéhicule',
                        subtitle: 'Utilitaire',
                        onTap: () {},
                      ),
                      ServiceCard(
                        lightBrown: lightBrown,  // ✅ Nouvelle couleur
                        cardBorder: cardBorder,
                        gifPath: 'assets/camion-de-machandises.png ',
                        title: 'Déménagement',
                        subtitle: 'Aide experte',
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom bar (5 items) - Remplacés par des GIFs
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: brown,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
          BottomNavigationBarItem(
            icon: GifIcon(gifPath: 'assets/gif/acceuil.png', size: 24),  // ✅ GIF au lieu d'icône
            label: 'Accueil'
          ),
          BottomNavigationBarItem(
            icon: GifIcon(gifPath: 'assets/gif/boite.png', size: 24),  // ✅ GIF au lieu d'icône
            label: 'Livraisons'
          ),
          BottomNavigationBarItem(
            icon: GifIcon(gifPath: 'assets/suivi.png', size: 24),  // ✅ GIF au lieu d'icône
            label: 'Suivi'
          ),
          BottomNavigationBarItem(
            icon: GifIcon(gifPath: 'assets/historique.png', size: 24),  // ✅ GIF au lieu d'icône
            label: 'Historique'
          ),
          BottomNavigationBarItem(
            icon: GifIcon(gifPath: 'assets/compte.png', size: 24),  // ✅ GIF au lieu d'icône
            label: 'Compte'
          ),
        ],
      ),
    );
  }
}

// ✅ Modifier ServiceCard pour accepter un GIF au lieu d'une icône
class ServiceCard extends StatelessWidget {
  final Color lightBrown;  // ✅ Changé de sand à lightBrown
  final Color cardBorder;
  final String gifPath;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ServiceCard({
    Key? key,
    required this.lightBrown,  // ✅ Changé de sand à lightBrown
    required this.cardBorder,
    required this.gifPath,
    required this.title,
    required this.subtitle,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: lightBrown,  // ✅ Fond de la carte en marron clair
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: cardBorder),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Cercle blanc avec GIF
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white,  // ✅ Cercle blanc au lieu de beige
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: GifIcon(gifPath: gifPath, size: 32),
                ),
              ),
              const SizedBox(height: 10),
              // Titre gras
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w800, 
                  fontSize: 15, 
                  height: 1.2, 
                  color: Colors.black
                ),
              ),
              const SizedBox(height: 6),
              // Sous-titre gris
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
