import 'package:flutter/material.dart';
import 'package:nextflutter_test_2/services/models/contact_model.dart';
import 'package:nextflutter_test_2/services/storage_service.dart';
import 'package:nextflutter_test_2/widget/adaptive_scaffold.dart';
import 'package:nextflutter_test_2/widget/cardview.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _storage = StorageService();
  List<ContactModel> _all = [];
  List<ContactModel> _filtered = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _all = await _storage.loadContacts();
    setState(() => _filtered = List.from(_all));
  }

  void _onQuery(String q) {
    final ql = q.toLowerCase();
    setState(() {
      _filtered = _all.where((c) {
        return c.nom.toLowerCase().contains(ql) ||
            c.postnom.toLowerCase().contains(ql) ||
            c.numero.toLowerCase().contains(ql) ||
            c.email.toLowerCase().contains(ql) ||
            c.adresse.toLowerCase().contains(ql);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      title: 'Recherche',
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              onChanged: _onQuery,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                labelText: 'Rechercher',
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _filtered.isEmpty
                  ? const Center(child: Text('Aucun résultat'))
                  : ListView.builder(
                      itemCount: _filtered.length,
                      itemBuilder: (context, index) {
                        final c = _filtered[index];
                        return cardView(
                          c.nom,
                          c.postnom,
                          c.numero,
                          c.isFavorite,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
