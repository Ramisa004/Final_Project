import 'package:supabase_flutter/supabase_flutter.dart';

class NotesService {
  static final _supabase = Supabase.instance.client;

  /// Add new reflection
  static Future<void> addReflection(String content) async {
    final user = _supabase.auth.currentUser;
    if (user == null) {
      throw Exception('User not logged in');
    }

    await _supabase.from('reflections').insert({
      'user_id': user.id,
      'content': content,
    });
  }

  /// Get all reflections (latest first)
  static Future<List<Map<String, dynamic>>> getReflections() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return [];

    final data = await _supabase
        .from('reflections')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }
}
