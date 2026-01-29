import 'package:flutter/material.dart';

class TouchBox extends StatelessWidget {
  final Offset position;
  final String status;

  const TouchBox({
    super.key,
    required this.position,
    required this.status,
  });

  Color _getColorForStatus(String status) {
    switch (status) {
      case 'correct':
        return Colors.green;
      case 'wrong':
        return Colors.red;
      default:
        return Colors.yellow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx - 20,
      top: position.dy - 20,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(
            color: _getColorForStatus(status),
            width: 3,
          ),
        ),
      ),
    );
  }
}
