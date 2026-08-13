import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nextflutter_test_2/widget/adaptive_scaffold.dart';

class Formulaire extends StatefulWidget {
  const Formulaire({super.key});

  @override
  State<Formulaire> createState() => _FormulaireState();
}

class _FormulaireState extends State<Formulaire> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _postnom = TextEditingController();
  final _numero = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      title: 'Ajouter un contact',
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nom,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Votre nom',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le nom est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _postnom,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Votre postnom',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le postnom est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _numero,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Votre numéro',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le numéro est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      _formKey.currentState?.save();
                    }
                    context.go('/');
                  },
                  child: const Text('Enregistrer'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
