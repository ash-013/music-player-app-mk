import 'package:flutter/material.dart';
import 'package:music_player_app_mk/model/playlist_provider.dart';
import 'package:music_player_app_mk/pages/home_page.dart';
import 'package:music_player_app_mk/pages/settings_page.dart';
import 'package:music_player_app_mk/themes/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => PlaylistProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Music Player App MK',
      theme: Provider.of<ThemeProvider>(context).themeMode,
      home: const HomePage(),
      routes: {
        '/home': (context) => const HomePage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}
