import 'package:flutter/material.dart';
import '../../../utils/constants.dart';

class InteractiveStatsCard extends StatefulWidget {
  final int count;
  final String label;
  final String
  status; // For filtering: 'sent', 'processing', 'accepted', 'rejected'
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const InteractiveStatsCard({
    Key? key,
    required this.count,
    required this.label,
    required this.status,
    required this.icon,
    required this.color,
    required this.onTap,
  }) : super(key: key);

  @override
  State<InteractiveStatsCard> createState() => _InteractiveStatsCardState();
}

class _InteractiveStatsCardState extends State<InteractiveStatsCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: widget.color.withOpacity(_isPressed ? 0.2 : 0.1),
          border: Border.all(
            color: widget.color.withOpacity(_isPressed ? 0.6 : 0.3),
            width: _isPressed ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          boxShadow: _isPressed
              ? [
                  BoxShadow(
                    color: widget.color.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.icon, color: widget.color, size: 32),
            const SizedBox(height: 8),
            Text(
              '${widget.count}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: widget.color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 11,
                color: AppConstants.textSecondaryColor,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            if (_isPressed)
              Text(
                'Lihat Detail →',
                style: TextStyle(
                  fontSize: 10,
                  color: widget.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
