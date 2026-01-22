import 'package:supabase_flutter/supabase_flutter.dart';

class AyahService {
  static final _supabase = Supabase.instance.client;

  /// Fetch today's Ayah
  static Future<Map<String, dynamic>?> fetchTodayAyah() async {
    final today = DateTime.now().toIso8601String().split('T')[0];
    // example: 2026-01-08

    final response = await _supabase
        .from('ayah_of_the_day')
        .select()
        .eq('ayah_date', today)
        .maybeSingle();

    return response;
  }
}
