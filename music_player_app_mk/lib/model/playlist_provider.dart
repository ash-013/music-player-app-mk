import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:music_player_app_mk/model/song.dart';

class PlaylistProvider extends ChangeNotifier {
  final List<Song> _playlists = [
    Song(
      title: "Piano",
      artist: "Classical Piano",
      albumImage: "assets/images/img1.jpg",
      audioPath: "assets/audio/song1.mp3",
    ),
    Song(
      title: "Guitar",
      artist: "Acoustic Guitar",
      albumImage: "assets/images/img2.jpg",
      audioPath: "assets/audio/song2.mp3",
    ),
    Song(
      title: "Garageband",
      artist: "Garageband Artist",
      albumImage: "assets/images/img3.jpg",
      audioPath: "assets/audio/song3.mp3",
    ),
  ];

  int? _currentSong;

  // audio playlist
  final AudioPlayer _audioPlayer = AudioPlayer();

  // duration of current song
  Duration _currentDuration = Duration.zero;
  Duration _totalDuration = Duration.zero;

  PlaylistProvider() {
    listenToDuration();
  }

  // initially not playing
  bool _isPlaying = false;

  // play the song
  void playSong() async {
    if (_currentSong == null || _currentSong! >= _playlists.length) return;

    final String audioPath = _playlists[_currentSong!].audioPath;

    // For AssetSource, we need to provide path WITHOUT 'assets/' prefix
    // The audioplayers plugin expects just 'audio/song1.mp3', not 'assets/audio/song1.mp3'
    String cleanPath = audioPath;
    if (audioPath.startsWith('assets/')) {
      cleanPath = audioPath.substring(7); // Remove 'assets/' prefix
    }

    print('DEBUG: Original path: $audioPath');
    print('DEBUG: Clean path for AssetSource: $cleanPath');

    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(cleanPath));
      _isPlaying = true;
      print('DEBUG: Successfully started playing audio');
    } catch (e) {
      print('DEBUG: Error playing audio: $e');
      _isPlaying = false;
    }
    notifyListeners();
  } // pause the song

  void pauseSong() async {
    await _audioPlayer.pause();
    _isPlaying = false;
    notifyListeners();
  }

  // resume the song
  void resumeSong() async {
    await _audioPlayer.resume();
    _isPlaying = true;
    notifyListeners();
  }

  // pause or resume song
  void pauseOrResumeSong() {
    if (_isPlaying) {
      pauseSong();
    } else {
      // If no song is currently loaded or playing, start playing the current song
      if (_currentSong != null) {
        playSong();
      } else {
        resumeSong();
      }
    }
  }

  // seek to a specific position in the current song
  void seekToPosition(Duration position) {
    _audioPlayer.seek(position);
    notifyListeners();
  }

  // play the next song
  void playNextSong() {
    if (_currentSong != null) {
      if (_currentSong! < _playlists.length - 1) {
        _currentSong = _currentSong! + 1;
        playSong();
      } else {
        _currentSong = 0;
        playSong();
      }
    }
  }

  // play the previous song
  void playPreviousSong() async {
    if (_currentDuration.inSeconds > 5) {
      seekToPosition(Duration.zero);
    } else {
      if (_currentSong != null) {
        if (_currentSong! > 0) {
          _currentSong = _currentSong! - 1;
          playSong();
        } else {
          _currentSong = _playlists.length - 1;
          playSong();
        }
      }
    }
  }

  // listen to duration changes
  void listenToDuration() {
    _audioPlayer.onDurationChanged.listen((Duration d) {
      _totalDuration = d;
      notifyListeners();
    });

    _audioPlayer.onPositionChanged.listen((Duration p) {
      _currentDuration = p;
      notifyListeners();
    });

    _audioPlayer.onPlayerComplete.listen((event) {
      playNextSong();
      _currentDuration = Duration.zero;
      notifyListeners();
    });
  }

  List<Song> get playlists => _playlists;
  int? get currentSong => _currentSong;
  bool get isPlaying => _isPlaying;
  Duration get currentDuration => _currentDuration;
  Duration get totalDuration => _totalDuration;

  set currentSong(int? index) {
    _currentSong = index;
    if (index != null) {
      playSong();
    }
    notifyListeners();
  }
}
