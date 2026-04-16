import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/article.dart';
import '../providers/theme_provider.dart';
import '../providers/news_provider.dart';
import '../screens/detail_screen.dart';
import 'glass_container.dart';

class NewsCard extends StatelessWidget {
  final Article article;

  const NewsCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailScreen(article: article)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: GlassContainer(
          padding: const EdgeInsets.all(12),
          borderRadius: 20,
          color: AppTheme.lightCard,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image container with flat style
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    (article.imageUrl.isNotEmpty)
                        ? article.imageUrl
                        : 'https://via.placeholder.com/100x100?text=No+Image',
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 100,
                      width: 100,
                      color: isDark ? Colors.white12 : Colors.black12,
                      child: const Icon(Icons.broken_image),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.lightHighlight.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              article.sourceName.toUpperCase(),
                              style: const TextStyle(
                                color: AppTheme.lightHighlight,
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                        Consumer<NewsProvider>(
                          builder: (context, provider, _) {
                            return IconButton(
                              icon: Icon(
                                article.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                color: article.isFavorite ? Colors.pinkAccent : (isDark ? Colors.white54 : Colors.black54),
                                size: 20,
                              ),
                              onPressed: () {
                                provider.toggleFavorite(article);
                              },
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        height: 1.2,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      article.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.white60 : Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.access_time_rounded, size: 12, color: Theme.of(context).hintColor),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('MMM dd, yyyy').format(DateTime.parse(article.publishedAt)),
                          style: TextStyle(color: isDark ? Colors.white54 : Colors.black45, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
