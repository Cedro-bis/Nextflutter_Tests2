import 'package:shared_preferences/shared_preferences.dart';
import 'models/contact_model.dart';

class StorageService {
  static const _contactsKey = 'contacts_v1';

  Future<void> saveContacts(List<ContactModel> contacts) async {
    final prefs = await SharedPreferences.getInstance();
    final json = ContactModel.listToJson(contacts);
    await prefs.setString(_contactsKey, json);
  }

  Future<List<ContactModel>> loadContacts() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_contactsKey);
    if (json == null) return [];
    try {
      return ContactModel.listFromJson(json);
    } catch (_) {
      return [];
    }
  }
}
