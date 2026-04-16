import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'data/repositories/news_repository_impl.dart';
import 'data/sources/news_remote_source.dart';
import 'presentation/providers/news_provider.dart';
import 'presentation/providers/theme_provider.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/screens/welcome_screen.dart';
import 'core/theme/app_theme.dart';

void main() {
  // Dependency Injection
  final httpClient = http.Client();
  final remoteSource = NewsRemoteSourceImpl(client: httpClient);
  final repository = NewsRepositoryImpl(remoteSource: remoteSource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => NewsProvider(repository: repository),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),
      ],
      child: const NewsApp(),
    ),
  );
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Báo Mới',
          debugShowCheckedModeBanner: false,
          theme: themeProvider.currentTheme,
          home: const WelcomeScreen(),
        );
      },
    );
  }
}