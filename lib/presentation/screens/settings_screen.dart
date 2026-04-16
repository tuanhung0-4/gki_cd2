import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cài đặt'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Consumer2<ThemeProvider, AuthProvider>(
        builder: (context, themeProvider, authProvider, child) {
          return ListView(
            children: [
              ListTile(
                title: const Text('Chế độ sáng/tối'),
                trailing: Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    themeProvider.toggleTheme();
                  },
                ),
              ),
              const Divider(),
              if (authProvider.isLoggedIn) ...[
                ListTile(
                  title: const Text('Email:'),
                  subtitle: Text(authProvider.userEmail ?? ''),
                ),
                ListTile(
                  title: const Text('Đăng xuất'),
                  leading: const Icon(Icons.logout),
                  onTap: () async {
                    await authProvider.logout();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đã đăng xuất')),
                    );
                  },
                ),
              ] else ...[
                ListTile(
                  title: const Text('Đăng nhập'),
                  leading: const Icon(Icons.login),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                ),
                ListTile(
                  title: const Text('Đăng ký'),
                  leading: const Icon(Icons.person_add),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    );
                  },
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
