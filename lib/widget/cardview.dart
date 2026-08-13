import 'package:flutter/material.dart';

Widget cardView(String name, String postnom, String number, bool isFavorite) {
  return Card(
    child: ListTile(
      leading: Icon(Icons.account_circle, size: 24, color: Colors.blue),
      trailing: isFavorite
          ? Icon(Icons.star_rounded, color: Colors.red)
          : Icon(Icons.star_outline, color: Colors.red),
      title: Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$name $postnom',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),
            Text(number, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    ),
  );
}
