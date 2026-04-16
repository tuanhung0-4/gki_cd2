import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'main_navigation_screen.dart';
import '../widgets/glass_container.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              // Top Logo/Icon Card
              GlassContainer(
                borderRadius: 24,
                padding: const EdgeInsets.all(20),
                color: AppTheme.lightAccent,
                child: const Icon(
                  Icons.newspaper_rounded,
                  color: Colors.white,
                  size: 48,
                ),
              ),
              const Spacer(),
              const Text(
                'Ứng dụng tin tức',
                style: TextStyle(
                  color: AppTheme.lightSecondary,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'BÁO MỚI',
                style: TextStyle(
                  color: AppTheme.lightText,
                  fontSize: 56,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Cập nhật tin tức Việt Nam mới nhất, nhanh nhất và chính xác nhất.',
                style: TextStyle(
                  color: AppTheme.lightText,
                  fontSize: 18,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 48),
              // Dev Info Card
              GlassContainer(
                padding: const EdgeInsets.all(20),
                borderRadius: 20,
                color: AppTheme.lightCard,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppTheme.lightHighlight,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Nguyễn Tuấn Hưng',
                              style: TextStyle(
                                color: AppTheme.lightText,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              'MSSV: 20220213',
                              style: TextStyle(
                                color: AppTheme.lightText.withValues(alpha: 0.7),
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              'Lớp: DCCNTT10.10.2',
                              style: TextStyle(
                                color: AppTheme.lightText.withValues(alpha: 0.7),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 70,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.lightText,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'BẮT ĐẦU ĐỌC TIN',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      SizedBox(width: 12),
                      Icon(Icons.arrow_forward_rounded),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
