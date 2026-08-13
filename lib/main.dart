import 'package:flutter/material.dart';
import 'package:nextflutter_test_2/routes/routes_app.dart';
import 'package:nextflutter_test_2/theme/app_theme.dart';

final ValueNotifier<ThemeMode> valueNotifier = ValueNotifier(ThemeMode.system);
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: valueNotifier,
      builder: (context, currentMode, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: currentMode,
          title: 'Mon app',
          routerConfig: myRouter,
        );
      },
    );
  }
}
