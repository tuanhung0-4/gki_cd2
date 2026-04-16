import '../../domain/entities/article.dart';

class ArticleModel extends Article {
  ArticleModel({
    required super.id,
    required super.title,
    required super.description,
    required super.content,
    required super.imageUrl,
    required super.publishedAt,
    required super.sourceName,
    required super.url,
    super.isFavorite,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    // For NewsAPI.org or similar
    return ArticleModel(
      id: json['url'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['urlToImage'] ?? 'https://images.unsplash.com/photo-1504711432869-efd597cdd0bf?auto=format&fit=crop&q=80&w=800',
      publishedAt: json['publishedAt'] ?? DateTime.now().toIso8601String(),
      sourceName: json['source']?['name'] ?? 'Unknown Source',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'urlToImage': imageUrl,
      'publishedAt': publishedAt,
      'source': {'name': sourceName},
      'url': url,
    };
  }
}
