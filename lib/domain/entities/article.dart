class Article {
  final String id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String publishedAt;
  final String sourceName;
  final String url;
  bool isFavorite;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.publishedAt,
    required this.sourceName,
    required this.url,
    this.isFavorite = false,
  });

  Article copyWith({bool? isFavorite}) {
    return Article(
      id: id,
      title: title,
      description: description,
      content: content,
      imageUrl: imageUrl,
      publishedAt: publishedAt,
      sourceName: sourceName,
      url: url,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
