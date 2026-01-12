import 'package:flutter/material.dart';

class CustomerAvatar extends StatelessWidget {
  final String name;
  final double size;

  const CustomerAvatar({
    super.key,
    required this.name,
    this.size = 40,
  });

  Color _getColor(String name) {
    final colors = [
      Colors.red.shade100,
      Colors.green.shade100,
      Colors.blue.shade100,
      Colors.orange.shade100,
      Colors.purple.shade100,
      Colors.teal.shade100,
      Colors.pink.shade100,
    ];
    return colors[name.hashCode % colors.length];
  }

  Color _getTextColor(String name) {
     final colors = [
      Colors.red.shade900,
      Colors.green.shade900,
      Colors.blue.shade900,
      Colors.orange.shade900,
      Colors.purple.shade900,
      Colors.teal.shade900,
      Colors.pink.shade900,
    ];
    return colors[name.hashCode % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _getColor(name);
    final textColor = _getTextColor(name);
    
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        name.isNotEmpty ? name[0] : '?',
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: size * 0.4,
        ),
      ),
    );
  }
}
