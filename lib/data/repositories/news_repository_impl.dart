import '../../domain/entities/article.dart';
import '../../domain/repositories/news_repository.dart';
import '../sources/news_remote_source.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteSource remoteSource;

  NewsRepositoryImpl({required this.remoteSource});

  @override
  Future<List<Article>> getTopHeadlines() async {
    return await remoteSource.getTopHeadlines();
  }

  @override
  Future<List<Article>> searchNews(String query) async {
    return await remoteSource.searchNews(query);
  }
}
