import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:music_player_app_mk/components/neu_box.dart';
import 'package:music_player_app_mk/model/playlist_provider.dart';
import 'package:provider/provider.dart';

class SongPage extends StatelessWidget {
  const SongPage({super.key});

  // format duration into mm:ss
  String formatTime(Duration duration) {
    String twoDigitSeconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    String formattedTime = "${duration.inMinutes}:$twoDigitSeconds";
    return formattedTime;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PlaylistProvider>(
      builder: (context, value, child) {
        // get the playlist
        final playlist = value.playlists;
        // get the current song
        final currentSong = playlist.isNotEmpty && value.currentSong != null
            ? playlist[value.currentSong!]
            : null;

        // if no song is selected, return to home
        if (currentSong == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pop(context);
          });
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 13.0,
                right: 13.0,
                top: 20.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // app bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        padding: EdgeInsets.all(13),
                        icon: Icon(Icons.arrow_back),
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          Navigator.pop(context);
                        },
                      ),
                      Text(
                        'Playlist',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
                    ],
                  ),
                  // album artwork
                  const SizedBox(height: 30),
                  NeuBox(
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(currentSong.albumImage),
                        ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    currentSong.title.toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    currentSong.artist.toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              GestureDetector(
                                onTap: () {
                                  HapticFeedback.vibrate();
                                },
                                child: const SizedBox(
                                  width: 25,
                                  height: 25,
                                  child: Icon(
                                    Icons.favorite,
                                    color: Colors.red,
                                    size: 30,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  // song duration progress bar
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25.0,
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // start time
                        Text(formatTime(value.currentDuration)),
                        // shuffle
                        IconButton(
                          icon: Icon(
                            Icons.shuffle,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                          onPressed: () {},
                        ),
                        // repeat
                        IconButton(
                          icon: Icon(
                            Icons.repeat,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                          onPressed: () {},
                        ),
                        // end time
                        Text(formatTime(value.totalDuration)),
                      ],
                    ),
                  ),

                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 5.0,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 14.0,
                      ),
                    ),
                    child: Slider(
                      min: 0,
                      max: value.totalDuration.inSeconds.toDouble(),
                      value: value.currentDuration.inSeconds.toDouble().clamp(
                        0.0,
                        value.totalDuration.inSeconds.toDouble(),
                      ),
                      activeColor: Colors.green,
                      inactiveColor: Colors.grey,
                      onChanged: (double newValue) {
                        // Update the position while dragging
                        Provider.of<PlaylistProvider>(
                          context,
                          listen: false,
                        ).seekToPosition(Duration(seconds: newValue.toInt()));
                      },
                      onChangeEnd: (double newValue) {
                        HapticFeedback.lightImpact();
                      },
                    ),
                  ),
                  // playback controls
                  const SizedBox(height: 40),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: GestureDetector(
                          onTap: () {
                            HapticFeedback.heavyImpact();
                            value.playPreviousSong();
                          },
                          child: NeuBox(
                            child: const Icon(Icons.skip_previous, size: 40),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        flex: 2,
                        child: GestureDetector(
                          onTap: () {
                            HapticFeedback.heavyImpact();
                            if (value.currentSong != null) {
                              value.pauseOrResumeSong();
                            }
                          },
                          child: NeuBox(
                            child: value.isPlaying
                                ? Icon(Icons.pause, size: 50)
                                : Icon(Icons.play_arrow, size: 50),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        flex: 1,
                        child: GestureDetector(
                          onTap: () {
                            HapticFeedback.heavyImpact();
                            value.playNextSong();
                          },
                          child: NeuBox(child: Icon(Icons.skip_next, size: 40)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
