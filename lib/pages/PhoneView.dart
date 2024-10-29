import 'package:flutter/material.dart';
import "../config/GlobalThemData.dart";

// 安卓手机
import "phone/PhoneHome.dart";
import "phone/PhoneEvent.dart";
import "phone/PhoneProfile.dart";

class PhoneView extends StatefulWidget {
  const PhoneView({super.key});

  @override
  State<PhoneView> createState() => _PhoneViewState();
}

class _PhoneViewState extends State<PhoneView> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: GlobalThemData.lightThemeData,
      debugShowCheckedModeBanner: false,
      home: const _tabs()
    );
  }
}

class _tabs extends StatefulWidget {
  const _tabs({super.key});

  @override
  State<_tabs> createState() => _tabsState();
}

class _tabsState extends State<_tabs> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  int _currentIndex = 0;  // 存储选中了哪一个页面
  final List<Widget> _pages = [
    const PhoneHome(),
    const PhoneEvent(),
    const PhoneProfile(),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:  _pages[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          setState(() {
            _currentIndex = index;
          });
        },
        currentIndex: _currentIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "主页",
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.event),
              label: "活动"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "个人中心"
          ),
        ],
      ),

    );
  }
}

