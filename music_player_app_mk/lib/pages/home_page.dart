import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:music_player_app_mk/components/cutom_drawer.dart';
import 'package:music_player_app_mk/model/playlist_provider.dart';
import 'package:music_player_app_mk/model/song.dart';
import 'package:music_player_app_mk/pages/song_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // get playlist provider
  late final PlaylistProvider playlistProvider;

  @override
  void initState() {
    super.initState();
    playlistProvider = Provider.of<PlaylistProvider>(context, listen: false);
  }

  void _onSongTap(int index) {
    playlistProvider.currentSong = index;

    HapticFeedback.lightImpact();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SongPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Text('Playlists', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      drawer: const CutomDrawer(),
      body: Consumer<PlaylistProvider>(
        builder: (context, value, child) {
          final List<Song> playlists = value.playlists;
          return ListView.builder(
            itemCount: playlists.length,
            itemBuilder: (context, index) {
              final Song song = playlists[index];
              return ListTile(
                title: Text(song.title),
                subtitle: Text(song.artist),
                leading: Image.asset(song.albumImage),
                onTap: () {
                  HapticFeedback.lightImpact();
                  _onSongTap(index);
                },
              );
            },
          );
        },
      ),
    );
  }
}
