import 'package:flutter/material.dart';

// Windows平台
import "windows/WindowsHome.dart";
import "windows/WindowsEvent.dart";
import "windows/WindowsProfile.dart";

class WindowsPage extends StatefulWidget {
  const WindowsPage({super.key});

  @override
  State<WindowsPage> createState() => _WindowsPageState();
}

class _WindowsPageState extends State<WindowsPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          useMaterial3: true
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Windows Page"),
        ),
        body: const Center(
          child: Text("Windows Page",style: TextStyle(fontSize: 100),),
        ),
      ),
    );
  }
}
