import 'package:flutter/material.dart';

// 安卓手机
import "phone/PhoneHome.dart";
import "phone/PhoneEvent.dart";
import "phone/PhoneProfile.dart";

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          useMaterial3: true
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Phone Page"),
        ),
        body: const Center(
          child: Text("Phone Page"),
        ),
      ),
    );
  }
}
