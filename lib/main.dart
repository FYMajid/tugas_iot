import 'package:flutter/material.dart';
import 'config/theme.dart';
import 'providers/theme_provider.dart';
import 'screens/smart_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final ThemeProvider _themeProvider;

  @override
  void initState() {
    super.initState();
    _themeProvider = ThemeProvider();
  }

  @override
  void dispose() {
    _themeProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeProvider,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SmartHome IoT Dashboard',
        theme: AppThemes.lightTheme(),
        darkTheme: AppThemes.darkTheme(),
        themeMode: _themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        home: SmartHomeScreen(themeProvider: _themeProvider),
      ),
    );
  }
}
