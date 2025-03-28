import 'package:flutter/material.dart';

class PartingLine extends StatelessWidget {
  const PartingLine({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 20,
      child: Divider(
        height: 1.0,
        color: Colors.black38,
      ),
    );
  }
}