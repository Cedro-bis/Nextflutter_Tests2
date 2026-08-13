import 'package:flutter/material.dart';

Widget cardView(String name, String postnom, String number, bool isFavorite) {
  return Card(
    child: ListTile(
      leading: Icon(Icons.account_circle, size: 24, color: Colors.blue),
      trailing: isFavorite
          ? Icon(Icons.star, color: Colors.red)
          : Icon(Icons.star_outline, color: Colors.red),
      title: Text(
        " $name  $postnom",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      subtitle: Text(number),
    ),
  );
}
