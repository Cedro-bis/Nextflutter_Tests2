# nextflutter_test_2

Projet restructuré : ajout de persistance, recherche, tests et amélioration UI.

Principales modifications:
- Persistance des contacts via `SharedPreferences` (`lib/services/storage_service.dart`).
- Modèle `ContactModel` sérialisable (`lib/services/models/contact_model.dart`).
- Écran de recherche : [lib/pages/search_page.dart](lib/pages/search_page.dart#L1-L120).
- Ajout d'un 4ème écran dans la navigation principale via `AdaptiveScaffold`.
- Formulaire amélioré avec validation et sauvegarde persistante (`lib/pages/formulaire.dart`).
- Tests: `test/widget_test.dart`.

Pour exécuter:

```
flutter pub get
flutter test
flutter run
```
cliquer sur un contact pour afficher ses détails
