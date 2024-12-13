import 'package:flutter/material.dart';
import 'package:word_range_client/widgets/appInfo/AppInfoFooter.dart';
import 'package:word_range_client/widgets/appInfo/AppInfoHeader.dart';
import 'package:word_range_client/widgets/appInfo/AppInfoMenu.dart';

/// 关于APP页

class ApplicationInfo extends StatelessWidget {
  const ApplicationInfo ({super.key});

  Widget _layout() {
    return const Column(
      children: [
        AppInfoHeader(),
        Expanded(child: AppInfoMenu()),
        AppInfoFooter(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("关于APP")),
      body:  _layout()
    );
  }
}
