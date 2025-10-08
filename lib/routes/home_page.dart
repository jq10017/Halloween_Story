import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

final AudioPlayer _bg = AudioPlayer();
bool musicPlaying = false;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _startMusicIfNeeded() async {
    if (musicPlaying) return;
    await _bg.setReleaseMode(ReleaseMode.loop);
    await _bg.play(AssetSource('audio/halloween_theme.mp3'));
    musicPlaying = true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "🎃 Spooky Night Story",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text("Tap Start to begin"),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text("Start Story"),
                onPressed: () async {
                  await _startMusicIfNeeded();
                  if (context.mounted) Navigator.pushNamed(context, '/story');
                },
              ),
              const SizedBox(height: 10),
              Text(
                musicPlaying ? "Music: ON" : "Music: OFF",
                style: const TextStyle(color: Colors.orange),
              ),
            ],
          ),
        ),
      ),
    );
  }
}