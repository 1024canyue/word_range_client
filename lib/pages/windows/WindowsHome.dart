import "package:flutter/material.dart";
import '../pad/PadHome.dart';

class WindowsHome extends StatelessWidget {
  const WindowsHome({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: PadHome(),   // 先复用 要求由特殊需求再说
    );
  }
}
