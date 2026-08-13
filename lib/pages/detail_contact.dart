import 'package:flutter/material.dart';
import 'package:nextflutter_test_2/services/models/contact_model.dart';
import 'package:nextflutter_test_2/widget/adaptive_scaffold.dart';

class DetailContact extends StatelessWidget {
  final ContactModel currentContact;
  const DetailContact({super.key, required this.currentContact});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      title: 'Détail du contact',
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  child: Text(
                    '${currentContact.nom[0]}${currentContact.postnom[0]}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 60,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '${currentContact.nom} ${currentContact.postnom}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.black,
                  ),
                ),
                Text(
                  currentContact.numero,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                    border: Border.all(width: 2, color: Colors.grey),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Divider(),
                        Row(
                          children: [
                            const Icon(Icons.email),
                            const SizedBox(width: 8),
                            Text('Email : ${currentContact.email}'),
                          ],
                        ),
                        const Divider(),
                        Row(
                          children: [
                            const Icon(Icons.location_city),
                            const SizedBox(width: 8),
                            Text('Adresse : ${currentContact.adresse}'),
                          ],
                        ),
                        const Divider(),
                      ],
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
}
