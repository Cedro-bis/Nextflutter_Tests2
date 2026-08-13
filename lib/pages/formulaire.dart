import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nextflutter_test_2/services/models/contact_model.dart';
import 'package:nextflutter_test_2/services/storage_service.dart';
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
  final _email = TextEditingController();
  final _adresse = TextEditingController();
  final StorageService _storage = StorageService();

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
                    labelText: 'Votre prénom',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le prénom est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _postnom,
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
                TextFormField(
                  controller: _email,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Votre email',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'L\'email est obligatoire';
                    }
                    if (!value.contains('@')) return 'Email invalide';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _adresse,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Votre adresse',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'L\'adresse est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () async {
                    if (!(_formKey.currentState?.validate() ?? false)) return;
                    final newContact = ContactModel(
                      nom: _nom.text,
                      postnom: _postnom.text,
                      numero: _numero.text,
                      email: _email.text,
                      adresse: _adresse.text,
                      isFavorite: false,
                    );
                    final existing = await _storage.loadContacts();
                    final updated = [newContact, ...existing];
                    await _storage.saveContacts(updated);
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Contact enregistré')),
                    );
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
