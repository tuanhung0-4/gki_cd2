import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

abstract class NewsRemoteSource {
  Future<List<ArticleModel>> getTopHeadlines();
  Future<List<ArticleModel>> searchNews(String query);
}

class NewsRemoteSourceImpl implements NewsRemoteSource {
  final http.Client client;
  NewsRemoteSourceImpl({required this.client});

  // Using RSS2JSON as a proxy to get real Vietnamese news from VnExpress
  static const String _baseUrl = 'https://api.rss2json.com/v1/api.json?rss_url=';
  static const String _vnExpressRss = 'https://vnexpress.net/rss/tin-moi-nhat.rss';

  @override
  Future<List<ArticleModel>> getTopHeadlines() async {
    try {
      final response = await client.get(
        Uri.parse('$_baseUrl$_vnExpressRss'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List items = data['items'];
        return items.map((item) => _mapRssToArticle(item)).toList();
      } else {
        return _generateMockData();
      }
    } catch (e) {
      return _generateMockData();
    }
  }

  @override
  Future<List<ArticleModel>> searchNews(String query) async {
    try {
      // For search, we still use the main feed and filter locally for this free version
      final response = await client.get(
        Uri.parse('$_baseUrl$_vnExpressRss'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List items = data['items'];
        final articles = items.map((item) => _mapRssToArticle(item)).toList();
        return articles.where((a) => 
          a.title.toLowerCase().contains(query.toLowerCase()) || 
          a.description.toLowerCase().contains(query.toLowerCase())
        ).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  ArticleModel _mapRssToArticle(Map<String, dynamic> item) {
    // RSS2JSON often puts the image in the thumbnail or description
    String imageUrl = item['thumbnail'] ?? '';
    if (imageUrl.isEmpty && item['description'] != null) {
      // Try to extract image from description if thumbnail is missing
      final match = RegExp(r'<img src="(.*?)"').firstMatch(item['description']);
      if (match != null) imageUrl = match.group(1) ?? '';
    }

    return ArticleModel(
      id: item['guid'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: item['title'] ?? 'Không có tiêu đề',
      description: _stripHtml(item['description'] ?? 'Không có mô tả'),
      content: item['content'] ?? '',
      imageUrl: imageUrl.isNotEmpty ? imageUrl : 'https://images.unsplash.com/photo-1504711432869-efd597cdd0bf?auto=format&fit=crop&q=80&w=800',
      publishedAt: item['pubDate'] ?? DateTime.now().toIso8601String(),
      sourceName: 'VnExpress',
      url: item['link'] ?? item['guid'] ?? '',
    );
  }

  String _stripHtml(String htmlString) {
    return htmlString.replaceAll(RegExp(r'<[^>]*>|&nbsp;'), ' ').trim();
  }

  List<ArticleModel> _generateMockData() {
    return [
      ArticleModel(
        id: '1',
        title: 'Thị trường công nghệ Việt Nam tăng trưởng mạnh trong năm 2026',
        description: 'Các doanh nghiệp công nghệ tại Việt Nam đang có những bước tiến thần tốc...',
        content: 'Nội dung chi tiết về sự tăng trưởng của ngành công nghệ...',
        imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&q=80&w=800',
        publishedAt: DateTime.now().toIso8601String(),
        sourceName: 'Tin Công Nghệ',
        url: 'https://example.com/article1',
      ),
      ArticleModel(
        id: '2',
        title: 'Ra mắt ứng dụng Báo Mới với giao diện Flat UI hiện đại',
        description: 'Ứng dụng đọc tin mới nhất mang đến trải nghiệm người dùng tuyệt vời với phong cách thiết kế tối giản...',
        content: 'Báo Mới là sản phẩm tâm huyết của nhà phát triển Nguyễn Tuấn Hưng...',
        imageUrl: 'https://images.unsplash.com/photo-1504711432869-efd597cdd0bf?auto=format&fit=crop&q=80&w=800',
        publishedAt: DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
        sourceName: 'Báo Mới',
        url: 'https://example.com/article2',
      ),
    ];
  }
}
