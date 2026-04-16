import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/news_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F0817) : const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('YÊU THÍCH', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 16)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0F0817), Color(0xFF1B0B36)],
                )
              : const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFF5F5F5), Color(0xFFE0E0E0)],
                ),
        ),
        child: Consumer<NewsProvider>(
          builder: (context, provider, child) {
            if (provider.favorites.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withOpacity(0.02) : Colors.black.withOpacity(0.02),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.favorite_border_rounded, size: 80, color: isDark ? Colors.white10 : Colors.black12),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Danh sách yêu thích của bạn trống',
                      style: TextStyle(color: isDark ? Colors.white54 : Colors.black54, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Lưu các bài viết bạn yêu thích!',
                      style: TextStyle(color: isDark ? Colors.white24 : Colors.black38, fontSize: 14),
                    ),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.only(top: 16, bottom: 32),
              itemCount: provider.favorites.length,
              itemBuilder: (context, index) {
                return NewsCard(article: provider.favorites[index]);
              },
            );
          },
        ),
      ),
    );
  }
}
