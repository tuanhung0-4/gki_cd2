import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../providers/news_provider.dart';
import '../widgets/news_card.dart';
import '../widgets/glass_container.dart';
import 'favorites_screen.dart';
import '../providers/theme_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = context.read<NewsProvider>();
      provider.fetchNews();
      
      provider.addListener(() {
        if (provider.errorMessage != null && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(provider.errorMessage!),
              backgroundColor: AppTheme.lightHighlight,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            _buildSearchBar(),
            Expanded(
              child: Consumer<NewsProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading && provider.articles.isEmpty) {
                    return const Center(child: CircularProgressIndicator(color: AppTheme.lightAccent));
                  }
                  
                  if (provider.errorMessage != null && provider.articles.isEmpty) {
                    return _buildErrorView(provider);
                  }

                  return RefreshIndicator(
                    color: AppTheme.lightAccent,
                    onRefresh: () => provider.fetchNews(),
                    child: provider.articles.isEmpty
                        ? ListView(
                            children: [
                              SizedBox(height: MediaQuery.of(context).size.height * 0.3),
                              Center(
                                child: Text(
                                  'Không tìm thấy bài viết nào',
                                  style: TextStyle(color: theme.hintColor, fontSize: 16),
                                ),
                              ),
                            ],
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.only(top: 8),
                            itemCount: provider.articles.length,
                            itemBuilder: (context, index) {
                              return NewsCard(article: provider.articles[index]);
                            },
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'BÁO MỚI',
                style: TextStyle(
                  color: AppTheme.lightHighlight,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              Text(
                'Tin Hôm Nay',
                style: theme.textTheme.titleLarge,
              ),
            ],
          ),
          IconButton(
            icon: GlassContainer(
              padding: const EdgeInsets.all(8),
              borderRadius: 12,
              color: AppTheme.lightCard,
              child: const Icon(Icons.favorite_rounded, color: AppTheme.lightHighlight),
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesScreen()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: GlassContainer(
        borderRadius: 16,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        color: AppTheme.lightCard,
        child: TextField(
          controller: _searchController,
          onChanged: (value) {
             context.read<NewsProvider>().searchNews(value);
          },
          style: theme.textTheme.bodyMedium,
          decoration: InputDecoration(
            hintText: 'Tìm kiếm tin tức...',
            hintStyle: TextStyle(color: theme.hintColor),
            border: InputBorder.none,
            icon: const Icon(Icons.search, color: AppTheme.lightAccent, size: 20),
            suffixIcon: _searchController.text.isNotEmpty 
              ? IconButton(
                  icon: Icon(Icons.clear, color: theme.hintColor, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    context.read<NewsProvider>().fetchNews();
                  },
                )
              : null,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorView(NewsProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: AppTheme.lightHighlight),
          const SizedBox(height: 16),
          Text(provider.errorMessage!, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => provider.fetchNews(),
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.lightAccent),
            child: const Text('Thử lại'),
          ),
        ],
      ),
    );
  }
}

