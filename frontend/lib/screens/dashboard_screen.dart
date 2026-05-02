import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/room_card.dart';
import '../widgets/metric_card.dart';
import '../widgets/power_chart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<RoomModel> _rooms = sampleRooms();
  double _temp = 22.4;
  int _humidity = 48;
  Timer? _envTimer;

  @override
  void initState() {
    super.initState();
    // Subtle live flicker on env stats
    _envTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      final rng = Random();
      setState(() {
        _temp = 22.0 + rng.nextDouble() * 0.8;
        _humidity = 46 + rng.nextInt(5);
      });
    });
  }

  @override
  void dispose() {
    _envTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Page header ──
          _PageHeader(temp: _temp, humidity: _humidity)
              .animate()
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.1, end: 0),

          const SizedBox(height: 20),

          // ── Room cards ──
          _RoomGrid(rooms: _rooms)
              .animate(delay: 100.ms)
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.1, end: 0),

          const SizedBox(height: 20),

          // ── Metrics ──
          _MetricsRow()
              .animate(delay: 200.ms)
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.1, end: 0),

          const SizedBox(height: 20),

          // ── Chart ──
          const PowerChart()
              .animate(delay: 300.ms)
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.1, end: 0),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
//  Page header
// ─────────────────────────────────────────

class _PageHeader extends StatelessWidget {
  final double temp;
  final int humidity;
  const _PageHeader({required this.temp, required this.humidity});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 700;

    final titleSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.textPrimary, AppColors.accentCyan],
          ).createShader(bounds),
          child: Text(
            'Main Office Terminal',
            style: AppText.display(
              size: 28,
              weight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -0.01,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Real-time environmental synchronization for Sector 7-G',
          style: AppText.body(
            size: 13,
            color: AppColors.textSecondary,
            letterSpacing: 0.05,
          ),
        ),
      ],
    );

    final envStats = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _EnvStat(icon: '🌡️', label: 'AVG TEMP °C',
            value: '${temp.toStringAsFixed(1)}°C'),
        const SizedBox(width: 12),
        _EnvStat(icon: '💧', label: 'HUMIDITY',
            value: '$humidity%'),
      ],
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: titleSection),
          const SizedBox(width: 16),
          envStats,
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleSection,
        const SizedBox(height: 12),
        envStats,
      ],
    );
  }
}

class _EnvStat extends StatelessWidget {
  final String icon, label, value;
  const _EnvStat(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        border: Border.all(color: AppColors.borderDim),
        borderRadius: BorderRadius.circular(8),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x0A00C8FF), Colors.transparent],
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label,
                  style: AppText.display(
                      size: 7,
                      color: AppColors.textMuted,
                      letterSpacing: 0.15)),
              Text(value,
                  style: AppText.display(
                      size: 17,
                      color: AppColors.accentCyan,
                      letterSpacing: 0.05)),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
//  Room grid
// ─────────────────────────────────────────

class _RoomGrid extends StatelessWidget {
  final List<RoomModel> rooms;
  const _RoomGrid({required this.rooms});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final cols = width > 900 ? 4 : (width > 600 ? 2 : 1);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: cols == 4 ? 1.05 : 1.3,
      ),
      itemCount: rooms.length,
      itemBuilder: (_, i) => RoomCard(room: rooms[i]),
    );
  }
}

// ─────────────────────────────────────────
//  Metrics row
// ─────────────────────────────────────────

class _MetricsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final cols = width > 800 ? 3 : (width > 500 ? 2 : 1);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 2.0,
      ),
      itemCount: sampleMetrics.length,
      itemBuilder: (_, i) => MetricCard(
        metric: sampleMetrics[i],
        animDelay: i * 100,
      ),
    );
  }
}
