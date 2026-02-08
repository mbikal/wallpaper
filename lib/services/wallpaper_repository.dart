import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wally/models/wallpaper.dart';
import 'package:wally/services/supabase_service.dart';

class WallpaperRepository {
  WallpaperRepository({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  Future<List<Wallpaper>> search({required String query, int limit = 12}) async {
    if (!SupabaseService.isEnabled) {
      return [];
    }

    final trimmed = query.trim();

    var builder = _client.from('wallpapers').select().eq('is_active', true);

    if (trimmed.isNotEmpty) {
      builder = builder.or(
        'title.ilike.%$trimmed%,tags.cs.{${_escapeArrayToken(trimmed)}}',
      );
    }

    final response = await builder
        .order('created_at', ascending: false)
        .limit(limit);

    return (response as List)
        .map((item) => Wallpaper.fromMap(item as Map<String, dynamic>))
        .toList();
  }

  String _escapeArrayToken(String value) {
    return value.replaceAll('"', '\\"');
  }
}
