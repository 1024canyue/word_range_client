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
  late PageController _pageController;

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
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    _pageController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:  PageView(
          children: _pages,
          controller: _pageController,
          onPageChanged: (index){
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 200),
              curve: Curves.decelerate
          );
          setState(() {
            _currentIndex = index;
          });
        },
        currentIndex: _currentIndex,
        showUnselectedLabels: false,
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

