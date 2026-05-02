import 'dart:async';
import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class MetricCard extends StatefulWidget {
  final MetricModel metric;
  final int animDelay; // ms
  const MetricCard({super.key, required this.metric, this.animDelay = 0});

  @override
  State<MetricCard> createState() => _MetricCardState();
}

class _MetricCardState extends State<MetricCard> {
  double _current = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: widget.animDelay), _startCount);
  }

  void _startCount() {
    const fps = 60;
    const durationMs = 1200;
    final target = widget.metric.value.toDouble();
    final step = target / (durationMs / (1000 / fps));

    _timer = Timer.periodic(
      const Duration(milliseconds: 1000 ~/ fps),
      (t) {
        setState(() {
          _current = (_current + step).clamp(0, target);
        });
        if (_current >= target) t.cancel();
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final value = _current.toInt();
    final formatted = _formatNumber(value);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        border: Border.all(color: AppColors.borderDim),
        borderRadius: BorderRadius.circular(10),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x08000000), Colors.transparent],
        ),
      ),
      child: Stack(
        children: [
          // Background emoji
          Positioned(
            right: 8,
            top: 0,
            bottom: 0,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                widget.metric.bgEmoji,
                style: const TextStyle(fontSize: 52),
              ).opacity(0.06),
            ),
          ),

          // Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Label
              Text(
                widget.metric.label,
                style: AppText.display(
                  size: 8,
                  color: AppColors.accentCyan,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 8),

              // Value row
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  if (widget.metric.prefix.isNotEmpty)
                    Text(
                      widget.metric.prefix,
                      style: AppText.display(
                        size: 22,
                        color: AppColors.textSecondary,
                        letterSpacing: 0,
                      ),
                    ),
                  Text(
                    formatted,
                    style: AppText.display(
                      size: 38,
                      weight: FontWeight.w900,
                      color: AppColors.textPrimary,
                      letterSpacing: -0.01,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.metric.unit,
                    style: AppText.display(
                      size: 12,
                      color: AppColors.textSecondary,
                      letterSpacing: 0.1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Sub-text
              Row(
                children: [
                  Text(
                    widget.metric.subIcon,
                    style: TextStyle(
                      fontSize: 12,
                      color: widget.metric.subIcon == '↗'
                          ? AppColors.accentGreen
                          : AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Text(
                      widget.metric.subText,
                      style: AppText.mono(
                        size: 10,
                        color: AppColors.textMuted,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatNumber(int n) {
    final s = n.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}

extension on Widget {
  Widget opacity(double value) =>
      Opacity(opacity: value, child: this);
}
