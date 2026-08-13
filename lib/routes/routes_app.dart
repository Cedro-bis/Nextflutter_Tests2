import 'package:go_router/go_router.dart';
import 'package:nextflutter_test_2/pages/detail_contact.dart';
import 'package:nextflutter_test_2/pages/formulaire.dart';
import 'package:nextflutter_test_2/pages/historique.dart';
import 'package:nextflutter_test_2/pages/home_page.dart';
import 'package:nextflutter_test_2/pages/search_page.dart';
import 'package:nextflutter_test_2/services/models/contact_model.dart';

GoRouter myRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(
      path: '/historique',
      builder: (context, state) => const Historique(),
    ),
    GoRoute(path: '/form', builder: (context, state) => const Formulaire()),
    GoRoute(path: '/search', builder: (context, state) => const SearchPage()),
    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final contact = state.extra as ContactModel;
        return DetailContact(currentContact: contact);
      },
    ),
  ],
);
