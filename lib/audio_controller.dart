import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:on_audio_query/on_audio_query.dart';

class AudioController extends ChangeNotifier {
  final AudioPlayer audioPlayer = AudioPlayer();
  final OnAudioQuery audioQuery = OnAudioQuery();

  List<SongModel> songs = [];
  int currentSongIndex = -1;
  bool isPlaying = false;

  AudioController() {
    audioPlayer.playerStateStream.listen((state) {
      isPlaying = state.playing;
      notifyListeners();
    });
  }

  Future<void> fetchSongs() async {
    bool permissionStatus = await audioQuery.permissionsStatus();
    if (!permissionStatus) {
      await audioQuery.permissionsRequest();
    }
    songs = await audioQuery.querySongs(
      sortType: null,
      orderType: OrderType.ASC_OR_SMALLER,
      uriType: UriType.EXTERNAL,
      ignoreCase: true,
    );
    notifyListeners();
  }

  void playSong(int index) {
    currentSongIndex = index;
    try {
      audioPlayer.setAudioSource(
        AudioSource.uri(Uri.parse(songs[index].uri!)),
      );
      audioPlayer.play();
      notifyListeners();
    } catch (e) {
      debugPrint("Error playing audio: $e");
    }
  }

  void togglePlayPause() {
    if (isPlaying) {
      audioPlayer.pause();
    } else {
      audioPlayer.play();
    }
  }
}
