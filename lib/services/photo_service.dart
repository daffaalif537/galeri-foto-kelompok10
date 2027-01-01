import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/photo.dart';

class PhotoService {
  PhotoService({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;
  static const String _table = 'photos';
  static const String _bucket = 'photos';

  Stream<List<Photo>> streamPhotos() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .map((rows) => rows.map(Photo.fromMap).toList());
  }

  Future<List<Photo>> getPhotos() async {
    final rows = await _client
        .from(_table)
        .select()
        .order('created_at', ascending: false);
    return (rows as List)
        .map((e) => Photo.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> createPhoto({
    required String title,
    String? description,
    required XFile image,
  }) async {
    final bytes = await image.readAsBytes();
    final ext = image.name.split('.').last;
    final path = 'uploads/${DateTime.now().millisecondsSinceEpoch}.$ext';

    await _client.storage.from(_bucket).uploadBinary(path, bytes);
    final imageUrl = _client.storage.from(_bucket).getPublicUrl(path);

    await _client.from(_table).insert({
      'title': title,
      'description': description,
      'image_url': imageUrl,
    });
  }

  Future<void> updatePhoto({
    required Photo photo,
    required String title,
    String? description,
    XFile? newImage,
  }) async {
    String imageUrl = photo.imageUrl;

    if (newImage != null) {
      final bytes = await newImage.readAsBytes();
      final ext = newImage.name.split('.').last;
      final path = 'uploads/${DateTime.now().millisecondsSinceEpoch}.$ext';
      await _client.storage.from(_bucket).uploadBinary(path, bytes);
      imageUrl = _client.storage.from(_bucket).getPublicUrl(path);
    }

    await _client.from(_table).update({
      'title': title,
      'description': description,
      'image_url': imageUrl,
    }).eq('id', photo.id);
  }

  Future<void> deletePhoto(Photo photo) async {
    await _client.from(_table).delete().eq('id', photo.id);
  }
}

final photoService = PhotoService();