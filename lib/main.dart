import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import 'dart:io';

// 页面布局
import "pages/PhoneView.dart";
import "pages/PadView.dart";
import "pages/WindowsView.dart";

void main() async  {
  if(Platform.isWindows){
    WidgetsFlutterBinding.ensureInitialized();
    await windowManager.ensureInitialized();
    WindowOptions windowOptions = const WindowOptions(
      size: Size(1100, 700),
      minimumSize: Size(1100, 700),
      center: true,
      backgroundColor: Colors.transparent,
      skipTaskbar: false,
      // titleBarStyle: TitleBarStyle.hidden,
    );
    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }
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

