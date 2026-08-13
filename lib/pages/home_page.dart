import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nextflutter_test_2/main.dart';
import 'package:nextflutter_test_2/services/models/contact_model.dart';
import 'package:nextflutter_test_2/widget/adaptive_scaffold.dart';
import 'package:nextflutter_test_2/widget/cardview.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
          icon: isDark ? const Icon(Icons.light_mode) : const Icon(Icons.dark_mode),
        ),
      ],
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            final result = contacts[index];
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
