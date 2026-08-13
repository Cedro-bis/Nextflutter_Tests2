import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nextflutter_test_2/main.dart';
import 'package:nextflutter_test_2/services/models/contact_model.dart';
import 'package:nextflutter_test_2/services/storage_service.dart';
import 'package:nextflutter_test_2/widget/adaptive_scaffold.dart';
import 'package:nextflutter_test_2/widget/cardview.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _storage = StorageService();
  List<ContactModel> _contacts = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final loaded = await _storage.loadContacts();
    if (loaded.isEmpty) {
      // seed with sample data if nothing persisted yet
      _contacts = _sampleContacts();
      await _storage.saveContacts(_contacts);
    } else {
      _contacts = loaded;
    }
    setState(() {});
  }

  List<ContactModel> _sampleContacts() => [
    ContactModel(
      nom: 'Cedro',
      postnom: 'Bisimwa',
      numero: '+243993743957',
      email: 'cebistmus@gmail.com',
      adresse: 'Bukavu',
      isFavorite: false,
    ),
    ContactModel(
      nom: 'Cello',
      postnom: 'Bisimwa',
      numero: '+243993743543',
      email: 'cebisimwas@gmail.com',
      adresse: 'Kigali',
      isFavorite: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AdaptiveScaffold(
      title: 'Accueil',
      actions: [
        IconButton(
          onPressed: () {
            valueNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
          },
          icon: isDark
              ? const Icon(Icons.light_mode)
              : const Icon(Icons.dark_mode),
        ),
      ],
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: _contacts.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _contacts.length,
                itemBuilder: (context, index) {
                  final result = _contacts[index];
                  return InkWell(
                    onTap: () {
                      context.push('/detail', extra: result);
                    },
                    child: cardView(
                      result.nom,
                      result.postnom,
                      result.numero,
                      result.isFavorite,
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/form'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
