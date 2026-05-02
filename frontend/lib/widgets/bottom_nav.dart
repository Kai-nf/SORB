import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CoreBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onIndexChanged;

  const CoreBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onIndexChanged,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.grid_view_rounded, label: 'DASH'),
      _NavItem(icon: Icons.eco_outlined, label: 'ECO'),
      _NavItem(icon: Icons.bar_chart_rounded, label: 'STATS'),
      _NavItem(icon: Icons.hub_outlined, label: 'NODES'),
    ];

    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: Color(0xEB060D1A),
        border: Border(top: BorderSide(color: AppColors.borderDim)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final active = selectedIndex == i;
          return GestureDetector(
            onTap: () => onIndexChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: active
                    ? AppColors.accentCyan.withOpacity(0.06)
                    : Colors.transparent,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    items[i].icon,
                    size: 20,
                    color: active
                        ? AppColors.accentCyan
                        : AppColors.textMuted,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    items[i].label,
                    style: AppText.display(
                      size: 8,
                      color: active
                          ? AppColors.accentCyan
                          : AppColors.textMuted,
                      letterSpacing: 0.15,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
