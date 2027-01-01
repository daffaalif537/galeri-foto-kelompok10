class Photo {
  final String id;
  final String title;
  final String? description;
  final String imageUrl;
  final DateTime createdAt;

  const Photo({
    required this.id,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.createdAt,
  });

  factory Photo.fromMap(Map<String, dynamic> map) {
    return Photo(
      id: map['id'].toString(),
      title: (map['title'] ?? '').toString(),
      description: map['description']?.toString(),
      imageUrl: (map['image_url'] ?? map['imageUrl'] ?? '').toString(),
      createdAt: DateTime.tryParse((map['created_at'] ?? '').toString()) ??
          DateTime.now(),
    );
  }
}