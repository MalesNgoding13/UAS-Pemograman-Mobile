class News {
  final String title;
  final String description;
  final String imageUrl;

  News({
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      title: json['title']?.toString() ?? 'Tanpa Judul',
      description: json['description']?.toString() ?? 'Tidak ada deskripsi',
      imageUrl: json['imageurl']?.toString().startsWith('http') == true
          ? json['imageurl']
          : 'https://via.placeholder.com/150',
  );
  }}

