import 'package:flutter/material.dart';
import 'package:music_player_app_mk/components/cutom_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text('Playlists', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      drawer: const CutomDrawer(),
    );
  }
}
