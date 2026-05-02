import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class RoomCard extends StatefulWidget {
  final RoomModel room;
  const RoomCard({super.key, required this.room});

  @override
  State<RoomCard> createState() => _RoomCardState();
}

class _RoomCardState extends State<RoomCard>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  late AnimationController _dotCtrl;
  late Animation<double> _dotAnim;

  @override
  void initState() {
    super.initState();
    _dotCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    if (widget.room.status.animated) _dotCtrl.repeat(reverse: true);
    _dotAnim =
        Tween<double>(begin: 0.3, end: 1.0).animate(_dotCtrl);
  }

  @override
  void dispose() {
    _dotCtrl.dispose();
    super.dispose();
  }

  Color get _borderColor {
    if (widget.room.isAlert) {
      return _hovered
          ? AppColors.accentAmber.withOpacity(0.6)
          : AppColors.accentAmber.withOpacity(0.3);
    }
    return _hovered ? AppColors.borderBright : AppColors.borderDim;
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.bgCardHover : AppColors.bgCard,
          border: Border.all(color: _borderColor),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.room.name,
                    style: AppText.display(
                        size: 8,
                        color: AppColors.textMuted,
                        letterSpacing: 0.15),
                  ),
                ),
                Text('⋮',
                    style: TextStyle(
                        color: AppColors.textMuted, fontSize: 16)),
              ],
            ),
            const SizedBox(height: 10),

            // Status
            Row(
              children: [
                AnimatedBuilder(
                  animation: _dotAnim,
                  builder: (_, __) => Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.room.status.dotColor.withOpacity(
                          widget.room.status.animated
                              ? _dotAnim.value
                              : 1.0),
                      boxShadow: widget.room.status.animated
                          ? [
                              BoxShadow(
                                color: widget.room.status.dotColor
                                    .withOpacity(0.6 * _dotAnim.value),
                                blurRadius: 6,
                              )
                            ]
                          : null,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  widget.room.status.label,
                  style: AppText.body(
                    size: 13,
                    weight: FontWeight.w600,
                    color: widget.room.status.color,
                    letterSpacing: 0.04,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Controls
            ...widget.room.controls.map(
              (ctrl) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _ControlRow(control: ctrl, room: widget.room),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
//  Single control row with toggle
// ─────────────────────────────────────────

class _ControlRow extends StatefulWidget {
  final RoomControl control;
  final RoomModel room;
  const _ControlRow({required this.control, required this.room});

  @override
  State<_ControlRow> createState() => _ControlRowState();
}

class _ControlRowState extends State<_ControlRow> {
  bool get _isEmergency =>
      widget.room.isAlert && widget.control.label == 'Emergency Cool';

  Color get _toggleActiveColor =>
      _isEmergency ? AppColors.accentRed : AppColors.accentGreen;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(widget.control.icon,
            style: const TextStyle(fontSize: 13)),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            widget.control.label,
            style: AppText.body(
              size: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        // Toggle
        GestureDetector(
          onTap: () => setState(() => widget.control.isOn = !widget.control.isOn),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 40,
            height: 22,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              color: widget.control.isOn
                  ? _toggleActiveColor.withOpacity(0.9)
                  : const Color(0xFF1E2E40),
              border: widget.control.isOn
                  ? null
                  : Border.all(color: AppColors.borderDim),
              boxShadow: widget.control.isOn
                  ? [
                      BoxShadow(
                        color: _toggleActiveColor.withOpacity(0.45),
                        blurRadius: 8,
                      )
                    ]
                  : null,
            ),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 250),
              alignment: widget.control.isOn
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black38,
                        blurRadius: 4,
                        offset: Offset(0, 1))
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
