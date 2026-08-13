import 'package:flutter/material.dart';
import 'package:nextflutter_test_2/widget/adaptive_scaffold.dart';

class Historique extends StatelessWidget {
  const Historique({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      title: 'Historique',
      body: ListView.builder(
        itemCount: 50,
        itemBuilder: (builder, index) {
          return const Card(
            child: ListTile(
              trailing: Icon(Icons.call_missed, color: Colors.red),
              title: Text('Appel en absence'),
            ),
          );
        },
      ),
    );
  }
}
