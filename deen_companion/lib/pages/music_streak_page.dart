import 'package:flutter/material.dart';
import '../services/music_streak_service.dart';

class MusicStreakPage extends StatelessWidget {
  const MusicStreakPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Music Detox 🌱')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'One day at a time.\nChoose Allah over noise.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  await MusicStreakService.confirmNoMusicToday();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('🌱 Today recorded. Keep going!'),
                    ),
                  );
                },
                child: const Text('I didn’t listen to music today'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
