import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'quran_page.dart';
import 'tasbih_page.dart';
import 'dua_page.dart';
import 'upload_image_page.dart';
import 'notes_page.dart';
import 'music_streak_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Deen Companion'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/');
              }
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Assalamu Alaikum 🌿',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'May your heart stay at peace today',
              style: TextStyle(
                fontSize: 16,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 24),

            /// 🌸 FEATURE GRID
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1,
                children: [

                  _FeatureCard(
                    icon: Icons.menu_book,
                    title: 'Al‑Qur’an',
                    subtitle: 'Read & reflect',
                    color: const Color(0xFFE8F5E9),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const QuranPage()),
                      );
                    },
                  ),

                  _FeatureCard(
                    icon: Icons.fingerprint,
                    title: 'Tasbih',
                    subtitle: 'Dhikr counter',
                    color: const Color(0xFFE3F2FD),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TasbihPage()),
                      );
                    },
                  ),

                  _FeatureCard(
                    icon: Icons.wb_sunny,
                    title: 'Daily Duas',
                    subtitle: 'Morning & evening',
                    color: const Color(0xFFFFF3E0),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const DuasPage()),
                      );
                    },
                  ),

                  _FeatureCard(
                    icon: Icons.edit_note,
                    title: 'Reflections',
                    subtitle: 'Your private journal',
                    color: const Color(0xFFFCE4EC),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const NotesPage()),
                      );
                    },
                  ),

                  _FeatureCard(
                    icon: Icons.cloud_upload,
                    title: 'Upload Image',
                    subtitle: 'Memories & moments',
                    color: const Color(0xFFE1F5FE),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const UploadImagePage(),
                        ),
                      );
                    },
                  ),

                  _FeatureCard(
                    icon: Icons.park,
                    title: 'Music Detox',
                    subtitle: 'Grow your streak 🌱',
                    color: const Color(0xFFE8F5E9),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MusicStreakPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🌿 REUSABLE FEATURE CARD
class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 42,
                color: Colors.green.shade700,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
