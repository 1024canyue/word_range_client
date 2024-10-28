import 'package:flutter/material.dart';
import 'dart:io';

// 页面布局
import "pages/PhonePage.dart";
import "pages/PadPage.dart";
import "pages/WindowsPage.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    if(Platform.isAndroid){
      final bool isMobileLayout = MediaQuery.of(context).size.width < 600;
      if(isMobileLayout){
        return const PhonePage();
      }else{
        return const PadPage();
      }
    }else{
      return const WindowsPage();
    }
  }
}

