import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.notifications_outlined, color: AppColors.primary),
            title: const Text('Notifications'),
            trailing: Switch(value: true, onChanged: (v) {}, activeThumbColor: AppColors.primary),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.dark_mode_outlined, color: AppColors.primary),
            title: const Text('Dark Mode'),
            trailing: Switch(value: false, onChanged: (v) {}, activeThumbColor: AppColors.primary),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.language_outlined, color: AppColors.primary),
            title: const Text('Language'),
            trailing: const Text('English', style: TextStyle(color: AppColors.subtextLight)),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline, color: AppColors.primary),
            title: const Text('About ShopEase'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
