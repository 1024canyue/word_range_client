import 'package:flutter/material.dart';

class AppInfoFooter extends StatelessWidget {
  const AppInfoFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 85,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text("Design By Canyue"),
          Text("@Copylift 本项目基于Apache-2.0协议开源"),
          SizedBox(height: 10,)
        ],
      ),
    );
  }
}
