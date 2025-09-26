import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // ✅ Font Awesome
import 'package:supabase_flutter/supabase_flutter.dart';
import 'connexion.dart';

final supabase = Supabase.instance.client;

class InscriptionPage extends StatefulWidget {
  @override
  _InscriptionPageState createState() => _InscriptionPageState();
}

class _InscriptionPageState extends State<InscriptionPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String _selectedRole = 'Client';
  final List<String> _roles = ['Client', 'Livreur'];

  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),

                // --- Logo ---
                Center(
                  child: Image.asset(
                    'assets/diaspora.jpeg',
                    height: 100,
                    width: 100,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 20),

                // --- Titre ---
                Text(
                  "Créez votre compte",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),

                const SizedBox(height: 10),

                // --- Sous-titre ---
                Text(
                  "Rejoignez-nous pour des livraisons rapides et fiables.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Color(0xFF7F8C8D)),
                ),

                const SizedBox(height: 30),

                // --- Champs de formulaire ---
                _buildTextField(
                  "Nom complet",
                  _nomController,
                  icon: FontAwesomeIcons.user, // ✅ Font Awesome
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  "Email",
                  _emailController,
                  icon: FontAwesomeIcons.envelope,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  "Téléphone",
                  _telephoneController,
                  icon: FontAwesomeIcons.phone,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  "Mot de passe",
                  _passwordController,
                  icon: FontAwesomeIcons.lock,
                  isPassword: true,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  "Confirmer le mot de passe",
                  _confirmPasswordController,
                  icon: FontAwesomeIcons.lock,
                  isPassword: true,
                ),
                const SizedBox(height: 16),

                // --- Choix du rôle ---
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  items: _roles
                      .map(
                        (role) =>
                            DropdownMenuItem(value: role, child: Text(role)),
                      )
                      .toList(),
                  onChanged: (val) => setState(() => _selectedRole = val!),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // --- Bouton ---
                _loading
                    ? CircularProgressIndicator()
                    : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _handleSignUp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF8B4513),

                            // ✅ conserve ton style
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                          child: Text(
                            "S'INSCRIRE",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                const SizedBox(height: 20),

                // --- Lien vers connexion ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Vous avez déjà un compte ? ",
                      style: TextStyle(color: Colors.black),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => ConnexionPage()),
                        );
                      },
                      child: Text(
                        "Connectez-vous",
                        style: TextStyle(
                          color: Color(0xFF2E86C1),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // --- Conditions générales ---
                Text(
                  "En vous inscrivant, vous acceptez nos Conditions Générales et notre Politique de Confidentialité.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Color(0xFF7F8C8D)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    IconData? icon,
    bool isPassword = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      validator: (val) {
        if (val == null || val.isEmpty) return 'Veuillez remplir ce champ';
        if (label.contains("Confirmer") && val != _passwordController.text)
          return "Les mots de passe ne correspondent pas";
        return null;
      },
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: EdgeInsets.all(20),
          child: FaIcon(icon, color: Colors.black, size: 20),
        ), // ✅ Font Awesome Icon
        labelText: label,
        labelStyle: TextStyle(color: Color(0xFF333333)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      ),
    );
  }

  Future<void> _handleSignUp() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final nom = _nomController.text.trim();
    final telephone = _telephoneController.text.trim();
    final role = _selectedRole;

    try {
      final res = await supabase.auth.signUp(
        email: email,
        password: password,
        emailRedirectTo: 'io.supabase.flutter://login-callback/',
      );

      final user = res.user;
      if (user != null) {
        await supabase.from('profiles').insert({
          'id': user.id,
          'nom': nom,
          'telephone': telephone,
          'role': role,
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Compte créé ! Vérifier votre  email pour confirmer ton compte.',
            ),
            backgroundColor: Colors.green,
          ),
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
}
