import 'package:flutter/material.dart';

// 安卓平板
import "pad/PadHome.dart";
import "pad/PadEvent.dart";
import "pad/PadProfile.dart";

class PadPage extends StatefulWidget {
  const PadPage({super.key});

  @override
  State<PadPage> createState() => _PadPageState();
}

class _PadPageState extends State<PadPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Pad Page"),
        ),
        body: const Center(
          child: Text("Pad Page",style: TextStyle(fontSize: 200),),
        ),
      ),
    );
  }
}

