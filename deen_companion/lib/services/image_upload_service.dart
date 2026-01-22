import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ImageUploadService {
  static final _supabase = Supabase.instance.client;

  static Future<void> uploadImageWeb({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final user = _supabase.auth.currentUser;
    debugPrint('USER FROM APP: ${user?.id}');

    if (user == null) {
      throw Exception('User not logged in');
    }

    final storagePath =
        '${user.id}/${DateTime.now().millisecondsSinceEpoch}_$fileName';

    // 1️⃣ Upload to storage
    await _supabase.storage
        .from('images')
        .uploadBinary(storagePath, bytes);

    debugPrint('STORAGE UPLOAD OK');

    // 2️⃣ Get public URL
    final imageUrl =
        _supabase.storage.from('images').getPublicUrl(storagePath);

    debugPrint('IMAGE URL: $imageUrl');

    // 3️⃣ Insert into database
    await _supabase.from('user_images').insert({
      'user_id': user.id,
      'image_url': imageUrl,
    });

    debugPrint('DATABASE INSERT OK');
  }
}
