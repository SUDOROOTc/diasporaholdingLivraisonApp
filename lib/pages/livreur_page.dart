import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LivreurPage extends StatefulWidget {
  final String nom;  // ✅ Ajouter le paramètre nom
  const LivreurPage({super.key, required this.nom});

  @override
  _LivreurPageState createState() => _LivreurPageState();
}

class _LivreurPageState extends State<LivreurPage> {
  int _selectedIndex = 0; // ✅ Index de l'onglet sélectionné (0 = Tableau de bord)
  String _nom = '';  // ✅ Variable pour stocker le nom

  @override
  void initState() {
    super.initState();
    _loadNom();  // ✅ Charger le nom
  }

  Future<void> _loadNom() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _nom = prefs.getString('auth_nom') ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ AppBar avec titre et icône de profil
      appBar: AppBar(
        title: Column(
          children: [
            Text(
              "Espace Livreur",
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              _nom,  // ✅ Afficher le nom du livreur
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        actions: [
          // ✅ Bouton de profil à droite
          IconButton(
            icon: Icon(Icons.account_circle, color: Colors.black),
            onPressed: () {
              // ✅ Action pour ouvrir le profil
              print('Ouvrir le profil livreur: $_nom');
            },
          ),
        ],
      ),
      
      // ✅ Corps de la page avec navigation par onglets
      body: _buildBody(),
      
      // ✅ Barre de navigation inférieure
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index; // ✅ Met à jour l'onglet sélectionné
          });
        },
        type: BottomNavigationBarType.fixed, // ✅ Permet plus de 3 onglets
        selectedItemColor: Color(0xFF8B4513), // ✅ Couleur de l'onglet sélectionné
        unselectedItemColor: Colors.grey, // ✅ Couleur des onglets non sélectionnés
        items: [
          // ✅ Onglet Tableau de bord
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Tableau de bord",
          ),
          // ✅ Onglet Livraisons
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: "Livraisons",
          ),
          // ✅ Onglet Historique
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "Historique",
          ),
          // ✅ Onglet Gains
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: "Gains",
          ),
          // ✅ Onglet Paramètres
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Paramètres",
          ),
        ],
      ),
    );
  }

  // ✅ Fonction qui construit le contenu selon l'onglet sélectionné
  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildTableauDeBord(); // ✅ Onglet Tableau de bord
      case 1:
        return _buildLivraisons(); // ✅ Onglet Livraisons
      case 2:
        return _buildHistorique(); // ✅ Onglet Historique
      case 3:
        return _buildGains(); // ✅ Onglet Gains
      case 4:
        return _buildParametres(); // ✅ Onglet Paramètres
      default:
        return _buildTableauDeBord(); // ✅ Par défaut, affiche le tableau de bord
    }
  }

  // ✅ Tableau de bord du livreur
  Widget _buildTableauDeBord() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ Message de bienvenue
          Text(
            "Bonjour, Prêt pour vos livraisons ?",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 20),
          
          // ✅ Carte des statistiques
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Aujourd'hui",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 15),
                  
                  // ✅ Grille de statistiques
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.local_shipping,
                          label: "Livraisons",
                          value: "8",
                          color: Colors.blue,
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.attach_money,
                          label: "Gains",
                          value: "€45",
                          color: Colors.green,
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: _buildStatCard(
                          icon: Icons.timer,
                          label: "Temps",
                          value: "6h",
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          
          // ✅ Carte des actions rapides
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Actions rapides",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 15),
                  
                  // ✅ Boutons d'action
                  Row(
                    children: [
                      Expanded(
                        child: _buildActionButton(
                          icon: Icons.play_arrow,
                          label: "Démarrer",
                          onTap: () {
                            setState(() {
                              _selectedIndex = 1; // ✅ Bascule vers l'onglet Livraisons
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: _buildActionButton(
                          icon: Icons.stop,
                          label: "Arrêter",
                          onTap: () => print('Arrêter le service'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          
          // ✅ Section des livraisons en cours
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Livraisons en cours",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 15),
                  
                  // ✅ Liste des livraisons
                  _buildLivraisonItem("CMD-001", "En cours", Colors.orange, "12:30"),
                  _buildLivraisonItem("CMD-002", "En route", Colors.blue, "13:00"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Page des livraisons
  Widget _buildLivraisons() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Text(
          "Mes Livraisons",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 20),
        
        // ✅ Liste des livraisons
        _buildLivraisonCard("CMD-001", "123 Rue de la Paix", "456 Avenue des Champs", "En cours", Colors.orange, "12:30"),
        _buildLivraisonCard("CMD-002", "789 Boulevard Central", "321 Rue du Commerce", "En route", Colors.blue, "13:00"),
        _buildLivraisonCard("CMD-003", "654 Place de la République", "987 Rue de la Liberté", "En attente", Colors.grey, "14:00"),
        _buildLivraisonCard("CMD-004", "147 Avenue des Arts", "258 Rue de la Culture", "Terminée", Colors.green, "15:00"),
      ],
    );
  }

  // ✅ Page de l'historique
  Widget _buildHistorique() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Text(
          "Historique des livraisons",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 20),
        
        // ✅ Filtres par date
        Row(
          children: [
            Expanded(
              child: _buildFilterButton("Aujourd'hui", true),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _buildFilterButton("Cette semaine", false),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _buildFilterButton("Ce mois", false),
            ),
          ],
        ),
        SizedBox(height: 20),
        
        // ✅ Liste de l'historique
        _buildHistoriqueCard("CMD-001", "123 Rue de la Paix", "456 Avenue des Champs", "Terminée", "€8.50", "Hier"),
        _buildHistoriqueCard("CMD-002", "789 Boulevard Central", "321 Rue du Commerce", "Terminée", "€12.00", "Il y a 2 jours"),
        _buildHistoriqueCard("CMD-003", "654 Place de la République", "987 Rue de la Liberté", "Terminée", "€6.75", "Il y a 3 jours"),
      ],
    );
  }

  // ✅ Page des gains
  Widget _buildGains() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Mes Gains",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 20),
          
          // ✅ Carte des gains totaux
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    "Gains totaux",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "€156.75",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildGainItem("Aujourd'hui", "€45.00", Colors.blue),
                      _buildGainItem("Cette semaine", "€89.50", Colors.orange),
                      _buildGainItem("Ce mois", "€156.75", Colors.green),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          
          // ✅ Graphique des gains (simulation)
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Évolution des gains",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 20),
                  
                  // ✅ Barres de graphique simulées
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildGraphBar("Lun", 20, Colors.blue),
                      _buildGraphBar("Mar", 35, Colors.blue),
                      _buildGraphBar("Mer", 25, Colors.blue),
                      _buildGraphBar("Jeu", 40, Colors.blue),
                      _buildGraphBar("Ven", 30, Colors.blue),
                      _buildGraphBar("Sam", 45, Colors.blue),
                      _buildGraphBar("Dim", 20, Colors.blue),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Page des paramètres
  Widget _buildParametres() {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        Text(
          "Paramètres",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 20),
        
        // ✅ Options des paramètres
        _buildParametreOption(
          icon: Icons.person,
          title: "Profil",
          subtitle: "Modifier vos informations",
          onTap: () => print('Modifier le profil'),
        ),
        _buildParametreOption(
          icon: Icons.notifications,
          title: "Notifications",
          subtitle: "Gérer les alertes",
          onTap: () => print('Gérer les notifications'),
        ),
        _buildParametreOption(
          icon: Icons.location_on,
          title: "Zone de livraison",
          subtitle: "Définir votre zone",
          onTap: () => print('Définir la zone'),
        ),
        _buildParametreOption(
          icon: Icons.schedule,
          title: "Horaires",
          subtitle: "Définir vos disponibilités",
          onTap: () => print('Définir les horaires'),
        ),
        _buildParametreOption(
          icon: Icons.security,
          title: "Sécurité",
          subtitle: "Mot de passe et authentification",
          onTap: () => print('Paramètres de sécurité'),
        ),
        _buildParametreOption(
          icon: Icons.help,
          title: "Aide",
          subtitle: "Support et FAQ",
          onTap: () => print('Ouvrir l\'aide'),
        ),
        _buildParametreOption(
          icon: Icons.logout,
          title: "Déconnexion",
          subtitle: "Se déconnecter de l'application",
          onTap: () => print('Se déconnecter'),
        ),
      ],
    );
  }

  // ✅ Widget pour les cartes de statistiques
  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ✅ Widget pour les boutons d'action
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Color(0xFF8B4513),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Widget pour les éléments de livraison
  Widget _buildLivraisonItem(String numero, String statut, Color couleur, String heure) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: couleur,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  numero,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  statut,
                  style: TextStyle(
                    color: couleur,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Text(
            heure,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Widget pour les cartes de livraison
  Widget _buildLivraisonCard(String numero, String depart, String arrivee, String statut, Color couleur, String heure) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  numero,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: couleur.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    statut,
                    style: TextStyle(
                      color: couleur,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.red, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "De: $depart",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.green, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "À: $arrivee",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Heure: $heure",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF8B4513),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () => print('Démarrer la livraison: $numero'),
                  child: Text(
                    "Démarrer",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Widget pour les boutons de filtre
  Widget _buildFilterButton(String label, bool isSelected) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Color(0xFF8B4513) : Colors.grey[300],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: () {
        // ✅ Action de filtre
        print('Filtre: $label');
      },
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  // ✅ Widget pour les cartes d'historique
  Widget _buildHistoriqueCard(String numero, String depart, String arrivee, String statut, String gain, String date) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.2),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(Icons.check_circle, color: Colors.green),
        ),
        title: Text(
          numero,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("De: $depart"),
            Text("À: $arrivee"),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              gain,
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              date,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Widget pour les éléments de gain
  Widget _buildGainItem(String periode, String montant, Color couleur) {
    return Column(
      children: [
        Text(
          periode,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        SizedBox(height: 5),
        Text(
          montant,
          style: TextStyle(
            color: couleur,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  // ✅ Widget pour les barres de graphique
  Widget _buildGraphBar(String jour, double hauteur, Color couleur) {
    return Column(
      children: [
        Container(
          width: 20,
          height: hauteur,
          decoration: BoxDecoration(
            color: couleur,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        SizedBox(height: 5),
        Text(
          jour,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // ✅ Widget pour les options de paramètres
  Widget _buildParametreOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xFF8B4513).withOpacity(0.2),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(icon, color: Color(0xFF8B4513)),
        ),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
