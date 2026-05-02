import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class PowerChart extends StatelessWidget {
  const PowerChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        border: Border.all(color: AppColors.borderDim),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Text(
                'Fleet Power Distribution',
                style: AppText.display(
                    size: 12,
                    weight: FontWeight.w700,
                    letterSpacing: 0.08),
              ),
              const Spacer(),
              _LegendDot(color: const Color(0xFF1E4A8A), label: 'Grid'),
              const SizedBox(width: 16),
              _LegendDot(color: AppColors.accentGreen, label: 'Solar'),
            ],
          ),
          const SizedBox(height: 20),

          // Chart
          SizedBox(
            height: 140,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 100,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => const Color(0xE60A1628),
                    tooltipRoundedRadius: 6,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final label = rodIndex == 0 ? 'Grid' : 'Solar';
                      return BarTooltipItem(
                        '$label\n${rod.toY.toInt()}',
                        AppText.display(
                            size: 10,
                            color: rodIndex == 0
                                ? AppColors.accentCyan
                                : AppColors.accentGreen),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      interval: 25,
                      getTitlesWidget: (v, _) => Text(
                        v.toInt().toString(),
                        style: AppText.mono(
                            size: 9, color: AppColors.textMuted),
                      ),
                    ),
                  ),
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 22,
                      getTitlesWidget: (v, _) {
                        final idx = v.toInt();
                        if (idx < 0 || idx >= chartLabels.length) {
                          return const SizedBox();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            chartLabels[idx],
                            style: AppText.mono(
                                size: 9, color: AppColors.textMuted),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => FlLine(
                    color: AppColors.gridLine,
                    strokeWidth: 1,
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(
                        color: AppColors.accentCyan.withOpacity(0.1)),
                    left: BorderSide(
                        color: AppColors.accentCyan.withOpacity(0.05)),
                  ),
                ),
                barGroups: List.generate(chartLabels.length, (i) {
                  return BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: gridData[i],
                        color: const Color(0xD91E3C82),
                        width: 7,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      BarChartRodData(
                        toY: solarData[i],
                        color: AppColors.accentGreen.withOpacity(0.75),
                        width: 7,
                        borderRadius: BorderRadius.circular(3),
                        borderSide: BorderSide(
                          color: AppColors.accentGreen.withOpacity(0.9),
                          width: 1,
                        ),
                      ),
                    ],
                    barsSpace: 3,
                  );
                }),
              ),
              swapAnimationDuration: const Duration(milliseconds: 600),
              swapAnimationCurve: Curves.easeOut,
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 5),
        Text(label,
            style: AppText.body(size: 12, color: AppColors.textSecondary)),
      ],
    );
  }
}
