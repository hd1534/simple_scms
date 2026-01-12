import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
  });

  factory StatusBadge.fromStatus(String status) {
    Color color;
    switch (status) {
      case '예약금대기':
        color = Colors.orange;
        break;
      case '예약확정':
        color = Colors.green;
        break;
      case '촬영완료':
        color = Colors.blue;
        break;
      case '보정중':
        color = Colors.purple;
        break;
      case '출고완료':
        color = Colors.grey;
        break;
      default:
        color = Colors.grey;
    }
    return StatusBadge(label: status, color: color);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
