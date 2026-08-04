import 'package:flutter/material.dart';
import 'package:on_audio_query_v2/on_audio_query_v2.dart';
import 'package:provider/provider.dart';
import 'audio_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<AudioController>(context, listen: false).fetchSongs();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AudioController>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "My Music",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: controller.songs.isEmpty
          ? const Center(child: CircularProgressIndicator(color: Colors.deepPurpleAccent))
          : ListView.builder(
              itemCount: controller.songs.length,
              itemBuilder: (context, index) {
                final song = controller.songs[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: QueryArtworkWidget(
                      id: song.id,
                      type: ArtworkType.AUDIO,
                      nullArtworkWidget: const CircleAvatar(
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.music_note, color: Colors.white),
                      ),
                    ),
                    title: Text(
                      song.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      song.artist ?? "Unknown Artist",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    onTap: () => controller.playSong(index),
                  ),
                );
              },
            ),
      bottomNavigationBar: controller.currentSongIndex != -1
          ? Container(
              color: const Color(0xFF282828),
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  QueryArtworkWidget(
                    id: controller.songs[controller.currentSongIndex].id,
                    type: ArtworkType.AUDIO,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      controller.songs[controller.currentSongIndex].title,
                      maxLines: 1,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      controller.isPlaying ? Icons.pause_circle : Icons.play_circle,
                      color: Colors.deepPurpleAccent,
                      size: 36,
                    ),
                    onPressed: () => controller.togglePlayPause(),
                  ),
                ],
              ),
            )
          : null,
    );
  }
}
