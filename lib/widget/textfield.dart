import 'package:flutter/material.dart';

Widget onTextField(TextEditingController controller, String labelText) {
  return TextFormField(
    controller: controller,
    decoration: InputDecoration(
      border: const OutlineInputBorder(),
      labelText: labelText,
    ),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return 'Le $labelText est obligatoire';
      }
      return null;
    },
    onSaved: (value) => controller.text = value ?? '',
  );
}
