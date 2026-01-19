import 'package:flutter/material.dart';
import '../../../utils/status_utils.dart';

class ApplicationStatusBadge extends StatelessWidget {
  final String status;
  final double size;

  const ApplicationStatusBadge({required this.status, this.size = 80});

  @override
  Widget build(BuildContext context) {
    final color = StatusUtils.getStatusColor(status);
    final icon = StatusUtils.getStatusIcon(status);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            border: Border.all(color: color, width: 2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: size * 0.5),
        ),
        const SizedBox(height: 8),
        Text(
          status,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
