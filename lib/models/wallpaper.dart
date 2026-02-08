class Wallpaper {
  const Wallpaper({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.device,
    this.description,
    this.thumbnailUrl,
    this.resolution,
    this.orientation,
    this.tags = const [],
  });

  final String id;
  final String title;
  final String imageUrl;
  final String device;
  final String? description;
  final String? thumbnailUrl;
  final String? resolution;
  final String? orientation;
  final List<String> tags;

  factory Wallpaper.fromMap(Map<String, dynamic> map) {
    return Wallpaper(
      id: map['id']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      imageUrl: map['image_url']?.toString() ?? '',
      device: map['device']?.toString() ?? '',
      description: map['description']?.toString(),
      thumbnailUrl: map['thumbnail_url']?.toString(),
      resolution: map['resolution']?.toString(),
      orientation: map['orientation']?.toString(),
      tags: (map['tags'] as List?)?.map((e) => e.toString()).toList() ?? const [],
    );
  }
}
