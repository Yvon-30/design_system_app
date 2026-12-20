import 'package:flutter/material.dart';
import '../widgets/champ_texte_personnalise.dart';
import '../widgets/bouton_principal.dart';

class FormulairePage extends StatefulWidget {
  const FormulairePage({super.key});

  @override
  State<FormulairePage> createState() => _FormulairePageState();
}

class _FormulairePageState extends State<FormulairePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _validerFormulaire() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Formulaire validé avec succès !")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Formulaire")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              ChampTextePersonnalise(
                controller: _nomController,
                label: "Nom complet",
                validator: (valeur) {
                  if (valeur == null || valeur.isEmpty) {
                    return "Veuillez saisir votre nom";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ChampTextePersonnalise(
                controller: _emailController,
                label: "Email",
                validator: (valeur) {
                  if (valeur == null || valeur.isEmpty) {
                    return "Veuillez saisir votre email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              BoutonPrincipal(
                titre: "Valider",
                onPressed: _validerFormulaire,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
