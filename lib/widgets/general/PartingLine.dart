import 'package:flutter/material.dart';

class PartingLine extends StatelessWidget {
  const PartingLine({
    super.key,
    this.color = Colors.black38
  });

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      child: Divider(
        height: 1.0,
        color: color,
      ),
    );
  }
}