import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import 'package:window_manager/window_manager.dart';

// 页面布局
import 'bloc/UserBloc.dart';
import "pages/PadView.dart";
import "pages/PhoneView.dart";
import "pages/WindowsView.dart";

void main() async  {
  // Windows窗口限制
  if(Platform.isWindows){
    WidgetsFlutterBinding.ensureInitialized();
    await windowManager.ensureInitialized();
    WindowOptions windowOptions = const WindowOptions(
      size: Size(1100, 750),
      minimumSize: Size(1100, 750),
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
  runApp(
    BlocProvider(
      create: (context) => UserBloc(),
      child: const ToastificationWrapper(
        child: MyApp(),
      ),
    ),
  );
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

