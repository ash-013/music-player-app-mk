import 'package:flutter/material.dart';
import 'package:music_player_app_mk/model/song.dart';

class PlaylistProvider extends ChangeNotifier {
  final List<Song> _playlists = [];
}
