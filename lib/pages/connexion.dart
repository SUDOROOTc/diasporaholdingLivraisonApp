import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'inscription.dart';
import 'client_page.dart';
import 'livreur_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

class ConnexionPage extends StatefulWidget {
  @override
  _ConnexionPageState createState() => _ConnexionPageState();
}

class _ConnexionPageState extends State<ConnexionPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;
  bool _passwordVisible = false;

  @override
  void initState() {
    super.initState();
    _passwordVisible = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Image.asset(
                    'assets/diaspora.jpeg',
                    height: 100,
                    width: 100,
                    fit: BoxFit.contain,
                  ),
                ),

                SizedBox(height: 20),
                Text(
                  "Se connecter",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),

                // Email
                _buildTextField(
                  "Email",
                  _emailController,
                  icon: FontAwesomeIcons.envelope,
                ),

                SizedBox(height: 20),

                // Mot de passe
                _buildTextField(
                  "Mot de passe",
                  _passwordController,
                  icon: FontAwesomeIcons.lock,
                  isPassword: true,
                ),

                SizedBox(height: 30),

                // Bouton connexion
                ElevatedButton(
                  onPressed: _loading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF8B4513),
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: _loading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          'Se connecter',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                ),

                SizedBox(height: 20),

                // Lien vers inscription
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => InscriptionPage()),
                      );
                    },
                    child: Text(
                      "Créer un compte",
                      style: TextStyle(
                        color: Color(0xFF8B4513),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= Champ de formulaire avec icône centrée =================
  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool isPassword = false,
    required IconData icon,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword && !_passwordVisible,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),

        // Icône à gauche
        constraints: BoxConstraints(),
        prefixIcon: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [FaIcon(icon, color: Colors.black, size: 20)],
        ),

        // Icône à droite pour le mot de passe
        suffixIcon: isPassword
            ? IconButton(
                constraints:
                    BoxConstraints(), // supprime les contraintes par défaut
                icon: FaIcon(
                  _passwordVisible
                      ? FontAwesomeIcons.eyeSlash
                      : FontAwesomeIcons.eye,
                  color: Colors.black,
                  size: 20,
                ),
                onPressed: () {
                  setState(() {
                    _passwordVisible = !_passwordVisible;
                  });
                },
              )
            : null,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Veuillez remplir ce champ";
        }
        return null;
      },
    );
  }

  // ================= Méthode de connexion Supabase =================
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = response.user;
      if (user == null) {
        throw "Impossible de se connecter. Vérifie tes identifiants.";
      }

      final profile = await supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      final role = profile['role'] ?? 'Client';
      final nom = profile['nom'] ?? '';

      if (role == 'Livreur') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LivreurPage(nom: nom)),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ClientPage(nom: nom)),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e'), backgroundColor: Colors.red),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
