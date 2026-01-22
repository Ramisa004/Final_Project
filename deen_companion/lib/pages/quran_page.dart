import 'package:flutter/material.dart';
import '../services/quran_streak_service.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  late Future<Map<String, dynamic>> _streakFuture;

  @override
  void initState() {
    super.initState();
    _loadStreak();
  }

  void _loadStreak() {
    _streakFuture = QuranStreakService.getStreak();
  }

  Future<void> _markAsRead() async {
    final updated = await QuranStreakService.markTodayAsRead();

    if (updated) {
      _loadStreak();
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Streak updated 🌱')),
      );
    }
  }

  bool _alreadyReadToday(String? lastReadDate) {
    if (lastReadDate == null) return false;

    final last = DateTime.parse(lastReadDate);
    final now = DateTime.now();

    final lastDate = DateTime(last.year, last.month, last.day);
    final today = DateTime(now.year, now.month, now.day);

    return lastDate == today;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Qur’an Reflection'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<Map<String, dynamic>>(
          future: _streakFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final streak = snapshot.data!;
            final alreadyRead =
                _alreadyReadToday(streak['last_read_date']);

            return Column(
              children: [
                AyahOfTheDayCard(
                  alreadyReadToday: alreadyRead,
                  onMarkRead: _markAsRead,
                ),
                const SizedBox(height: 20),
                QuranStreakCard(
                  current: streak['current_streak'],
                  longest: streak['longest_streak'],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class AyahOfTheDayCard extends StatelessWidget {
  final bool alreadyReadToday;
  final VoidCallback onMarkRead;

  const AyahOfTheDayCard({
    super.key,
    required this.alreadyReadToday,
    required this.onMarkRead,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4CAF50), Color(0xFF81C784)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text(
            'Ayah of the Day',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'إِنَّ مَعَ الْعُسْرِ يُسْرًا',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              height: 1.8,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Inna ma‘al‑‘usri yusrā',
            style: TextStyle(
              color: Colors.white70,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Indeed, with hardship comes ease.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  alreadyReadToday ? Colors.grey[300] : Colors.white,
              foregroundColor: const Color(0xFF2E7D32),
            ),
            icon: Icon(
              alreadyReadToday ? Icons.lock : Icons.check_circle,
            ),
            label: Text(
              alreadyReadToday
                  ? 'Already read today 🌿'
                  : 'Mark as Read Today',
            ),
            onPressed: alreadyReadToday ? null : onMarkRead,
          ),
        ],
      ),
    );
  }
}

class QuranStreakCard extends StatelessWidget {
  final int current;
  final int longest;

  const QuranStreakCard({
    super.key,
    required this.current,
    required this.longest,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFFE8F5E9),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.local_fire_department,
              color: Color(0xFF4CAF50),
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Qur’an Reading Streak',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '🔥 $current days (best: $longest)',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
