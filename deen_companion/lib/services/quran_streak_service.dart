import 'package:supabase_flutter/supabase_flutter.dart';

class QuranStreakService {
  static final _supabase = Supabase.instance.client;

  // ===============================
  // STEP 2: FETCH STREAK
  // ===============================
  static Future<Map<String, dynamic>> getStreak() async {
    final user = _supabase.auth.currentUser;

    if (user == null) {
      return {
        'current_streak': 0,
        'longest_streak': 0,
        'last_read_date': null,
      };
    }

    final data = await _supabase
        .from('quran_streaks')
        .select('current_streak, longest_streak, last_read_date')
        .eq('user_id', user.id)
        .maybeSingle();

    if (data == null) {
      return {
        'current_streak': 0,
        'longest_streak': 0,
        'last_read_date': null,
      };
    }

    return data;
  }

  // ===============================
  // STEP 3: MARK TODAY AS READ
  // ===============================
  static Future<bool> markTodayAsRead() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final existing = await _supabase
        .from('quran_streaks')
        .select()
        .eq('user_id', user.id)
        .maybeSingle();

    // First time ever
    if (existing == null) {
      await _supabase.from('quran_streaks').insert({
        'user_id': user.id,
        'current_streak': 1,
        'longest_streak': 1,
        'last_read_date': today.toIso8601String(),
      });
      return true;
    }

    final lastReadRaw = existing['last_read_date'];
    final lastRead =
        lastReadRaw == null ? null : DateTime.parse(lastReadRaw);

    // Already marked today → lock
    if (lastRead != null &&
        DateTime(lastRead.year, lastRead.month, lastRead.day) == today) {
      return false;
    }

    int current = existing['current_streak'];
    int longest = existing['longest_streak'];

    if (lastRead != null) {
      final diff = today
          .difference(DateTime(lastRead.year, lastRead.month, lastRead.day))
          .inDays;

      if (diff == 1) {
        current += 1;
      } else {
        current = 1;
      }
    } else {
      current = 1;
    }

    if (current > longest) longest = current;

    await _supabase.from('quran_streaks').update({
      'current_streak': current,
      'longest_streak': longest,
      'last_read_date': today.toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('user_id', user.id);

    return true;
  }
}
