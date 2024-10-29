import 'package:flutter/material.dart';
import 'dart:io';

// 页面布局
import "pages/PhoneView.dart";
import "pages/PadView.dart";
import "pages/WindowsView.dart";

void main() async  {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    if(Platform.isAndroid){
      final bool isMobileLayout = MediaQuery.of(context).size.width < 600;
      if(isMobileLayout){
        return const PhoneView();
      }else{
        return const PadView();
      }
    }else{   // 目前只支持安卓、Windows
      return const WindowsView();
    }
  }
}

