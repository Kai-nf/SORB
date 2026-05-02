import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  final String icon;
  const PlaceholderScreen(
      {super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(icon, style: const TextStyle(fontSize: 48)),
          const SizedBox(height: 16),
          Text(
            title,
            style: AppText.display(
                size: 18, color: AppColors.textSecondary, letterSpacing: 0.1),
          ),
          const SizedBox(height: 8),
          Text(
            'Coming soon',
            style: AppText.mono(size: 12, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
