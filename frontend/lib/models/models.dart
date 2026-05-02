import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────
//  Room status enum
// ─────────────────────────────────────────

enum RoomStatus { occupied, empty, crowded, warning }

extension RoomStatusX on RoomStatus {
  String get label {
    switch (this) {
      case RoomStatus.occupied: return 'Occupied';
      case RoomStatus.empty:    return 'Empty';
      case RoomStatus.crowded:  return '12 Occupants';
      case RoomStatus.warning:  return '⚠ High Usage';
    }
  }

  Color get color {
    switch (this) {
      case RoomStatus.occupied: return AppColors.accentGreen;
      case RoomStatus.empty:    return AppColors.textMuted;
      case RoomStatus.crowded:  return AppColors.accentCyan;
      case RoomStatus.warning:  return AppColors.accentAmber;
    }
  }

  Color get dotColor => color;

  bool get animated => this != RoomStatus.empty;
}

// ─────────────────────────────────────────
//  Room control
// ─────────────────────────────────────────

class RoomControl {
  final String icon;
  final String label;
  bool isOn;

  RoomControl({
    required this.icon,
    required this.label,
    required this.isOn,
  });
}

// ─────────────────────────────────────────
//  Room model
// ─────────────────────────────────────────

class RoomModel {
  final String name;
  final RoomStatus status;
  final List<RoomControl> controls;
  final bool isAlert;

  RoomModel({
    required this.name,
    required this.status,
    required this.controls,
    this.isAlert = false,
  });
}

// ─────────────────────────────────────────
//  Static sample data
// ─────────────────────────────────────────

List<RoomModel> sampleRooms() => [
  RoomModel(
    name: 'CONFERENCE A',
    status: RoomStatus.occupied,
    controls: [
      RoomControl(icon: '📍', label: 'Main Lights', isOn: true),
      RoomControl(icon: '❄️', label: 'Climate Ctrl', isOn: true),
    ],
  ),
  RoomModel(
    name: 'EXECUTIVE SUITE',
    status: RoomStatus.empty,
    controls: [
      RoomControl(icon: '📍', label: 'Main Lights', isOn: false),
      RoomControl(icon: '❄️', label: 'Climate Ctrl', isOn: false),
    ],
  ),
  RoomModel(
    name: 'OPEN WORKSPACE',
    status: RoomStatus.crowded,
    controls: [
      RoomControl(icon: '🌿', label: 'Eco-Lighting', isOn: true),
      RoomControl(icon: '💨', label: 'Purification', isOn: true),
    ],
  ),
  RoomModel(
    name: 'SERVER ROOM',
    status: RoomStatus.warning,
    isAlert: true,
    controls: [
      RoomControl(icon: '🔥', label: 'Emergency Cool', isOn: true),
      RoomControl(icon: '📡', label: 'Monitoring', isOn: true),
    ],
  ),
];

// ─────────────────────────────────────────
//  Metric model
// ─────────────────────────────────────────

class MetricModel {
  final String label;
  final String prefix;
  final int value;
  final String unit;
  final String subIcon;
  final String subText;
  final String bgEmoji;

  const MetricModel({
    required this.label,
    required this.value,
    required this.unit,
    required this.subIcon,
    required this.subText,
    required this.bgEmoji,
    this.prefix = '',
  });
}

const sampleMetrics = [
  MetricModel(
    label: 'ENERGY SAVINGS',
    value: 4280,
    unit: 'WATTS',
    subIcon: '↗',
    subText: '12% increase from last month',
    bgEmoji: '⚡',
  ),
  MetricModel(
    label: 'COST SAVINGS',
    prefix: '\$',
    value: 1452,
    unit: 'USD',
    subIcon: '📅',
    subText: 'Q3 fiscal performance',
    bgEmoji: '💰',
  ),
  MetricModel(
    label: 'ENVIRONMENTAL IMPACT',
    value: 342,
    unit: 'TREES',
    subIcon: '♻',
    subText: 'Equivalent CO2 offset recognized',
    bgEmoji: '🌲',
  ),
];

// ─────────────────────────────────────────
//  Chart data
// ─────────────────────────────────────────

const chartLabels = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
const gridData    = [55.0, 62.0, 70.0, 68.0, 52.0, 60.0, 58.0, 72.0, 48.0, 80.0, 74.0, 50.0];
const solarData   = [30.0, 35.0, 50.0, 48.0, 44.0, 55.0, 60.0, 65.0, 42.0, 68.0, 70.0, 38.0];
