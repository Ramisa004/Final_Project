import 'package:supabase_flutter/supabase_flutter.dart';

class MusicStreakService {
  static final _supabase = Supabase.instance.client;

  static Future<void> confirmNoMusicToday() async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('Not logged in');

    final today = DateTime.now();
    final todayDate =
        DateTime(today.year, today.month, today.day);

    final data = await _supabase
        .from('music_streaks')
        .select()
        .eq('user_id', user.id)
        .maybeSingle();

    if (data == null) {
      // First time ever
      await _supabase.from('music_streaks').insert({
        'user_id': user.id,
        'current_streak': 1,
        'last_check_date': todayDate.toIso8601String(),
        'trees_planted': 0,
      });
      return;
    }

    final lastDate =
        DateTime.parse(data['last_check_date']);

    if (lastDate == todayDate) {
      // Already confirmed today
      return;
    }

    final difference = todayDate.difference(lastDate).inDays;

    int newStreak = difference == 1 ? data['current_streak'] + 1 : 1;
    int trees = data['trees_planted'];

    if (newStreak % 3 == 0) {
      trees += 1;
    }

    await _supabase.from('music_streaks').update({
      'current_streak': newStreak,
      'last_check_date': todayDate.toIso8601String(),
      'trees_planted': trees,
    }).eq('user_id', user.id);
  }
}
