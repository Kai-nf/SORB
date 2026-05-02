import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class CoreTopBar extends StatefulWidget implements PreferredSizeWidget {
  final int selectedNav;
  final ValueChanged<int> onNavChanged;

  const CoreTopBar({
    super.key,
    required this.selectedNav,
    required this.onNavChanged,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  State<CoreTopBar> createState() => _CoreTopBarState();
}

class _CoreTopBarState extends State<CoreTopBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowCtrl;
  late Animation<double> _glowAnim;

  @override
  void initState() {
    super.initState();
    _glowCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _glowAnim = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _glowCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final navItems = ['DASHBOARD', 'ENERGY', 'ANALYTICS', 'SYSTEM'];

    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.bgBase.withOpacity(0.9),
        border: const Border(
          bottom: BorderSide(color: AppColors.borderDim),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: [
            // ── Brand ──
            AnimatedBuilder(
              animation: _glowAnim,
              builder: (_, __) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.accentCyan),
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accentCyan
                              .withOpacity(0.4 * _glowAnim.value),
                          blurRadius: 12,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text('⬡',
                          style: TextStyle(
                              fontSize: 13, color: AppColors.accentCyan)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'CORE-OS SYNC',
                    style: AppText.display(
                      size: 12,
                      color: AppColors.accentCyan,
                      letterSpacing: 0.15,
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // ── Nav tabs ──
            Row(
              children: List.generate(navItems.length, (i) {
                final active = widget.selectedNav == i;
                return GestureDetector(
                  onTap: () => widget.onNavChanged(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: active
                          ? Colors.transparent
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(4),
                      border: Border(
                        bottom: BorderSide(
                          color: active
                              ? AppColors.accentCyan
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      navItems[i],
                      style: AppText.display(
                        size: 9,
                        color: active
                            ? AppColors.accentCyan
                            : AppColors.textSecondary,
                        letterSpacing: 0.12,
                      ),
                    ),
                  ),
                );
              }),
            ),

            const Spacer(),

            // ── Status badge ──
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('SYSTEM STATUS',
                    style: AppText.display(
                        size: 7,
                        color: AppColors.textMuted,
                        letterSpacing: 0.12)),
                const SizedBox(height: 2),
                Text('OPTIMIZED',
                    style: AppText.display(
                        size: 10,
                        color: AppColors.accentGreen,
                        letterSpacing: 0.1)),
              ],
            ),
            const SizedBox(width: 12),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1A3A5C), Color(0xFF0D2540)],
                ),
                border: Border.all(color: AppColors.borderBright),
              ),
              child: const Center(
                  child: Text('👤', style: TextStyle(fontSize: 14))),
            ),
          ],
        ),
      ),
    );
  }
}
