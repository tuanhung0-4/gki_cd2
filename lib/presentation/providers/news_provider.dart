import 'package:flutter/material.dart';
import '../../domain/entities/article.dart';
import '../../domain/repositories/news_repository.dart';
import '../../core/database/database_helper.dart';

class NewsProvider with ChangeNotifier {
  final NewsRepository repository;
  final DatabaseHelper _dbHelper = DatabaseHelper();

  List<Article> _articles = [];
  List<Article> _favorites = [];
  bool _isLoading = false;
  String? _errorMessage;

  NewsProvider({required this.repository}) {
    _loadFavorites();
  }

  List<Article> get articles => _articles;
  List<Article> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> _loadFavorites() async {
    _favorites = await _dbHelper.getFavorites();
    notifyListeners();
  }

  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final fetchedArticles = await repository.getTopHeadlines();
      // Merge with favorites to maintain "isFavorite" state
      _articles = await Future.wait(fetchedArticles.map((article) async {
        final isFav = await _dbHelper.isFavorite(article.id);
        return article.copyWith(isFavorite: isFav);
      }));
    } catch (e) {
      _errorMessage = 'Không thể tải tin tức. Vui lòng kiểm tra kết nối.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchNews(String query) async {
    if (query.isEmpty) {
      return fetchNews();
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await repository.searchNews(query);
       _articles = await Future.wait(results.map((article) async {
        final isFav = await _dbHelper.isFavorite(article.id);
        return article.copyWith(isFavorite: isFav);
      }));
    } catch (e) {
      _errorMessage = 'Tìm kiếm thất bại.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(Article article) async {
    final isFav = await _dbHelper.isFavorite(article.id);
    if (isFav) {
      await _dbHelper.deleteFavorite(article.id);
      _favorites.removeWhere((f) => f.id == article.id);
    } else {
      await _dbHelper.insertFavorite(article);
      _favorites.add(article.copyWith(isFavorite: true));
    }
    
    // Update local articles list isFavorite status
    _articles = _articles.map((a) {
      if (a.id == article.id) {
        return a.copyWith(isFavorite: !isFav);
      }
      return a;
    }).toList();

    notifyListeners();
  }
}
