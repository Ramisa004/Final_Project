import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

Future<void> ensureDefaultTasbihs() async {
  final user = supabase.auth.currentUser;
  if (user == null) return;

  final existing = await supabase
      .from('tasbih')
      .select('id')
      .eq('user_id', user.id)
      .limit(1);

  if (existing.isNotEmpty) return;

  await supabase.from('tasbih').insert([
    {
      'user_id': user.id,
      'name': 'Alhamdulillah',
      'text': 'Alhamdulillah',
      'count': 0,
    },
    {
      'user_id': user.id,
      'name': 'Astaghfirullah',
      'text': 'Astaghfirullah',
      'count': 0,
    },
    {
      'user_id': user.id,
      'name': 'SubhanAllah',
      'text': 'SubhanAllah',
      'count': 0,
    },
    {
      'user_id': user.id,
      'name': 'La ilaha illa anta',
      'text':
          'La ilaha illa anta subhanaka inni kuntu minaz-zalimin',
      'count': 0,
    },
  ]);
}
