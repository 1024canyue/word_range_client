import "../config/GlobalThemData.dart";
import 'package:flutter/material.dart';

// Windows平台
import "windows/WindowsHome.dart";
import "windows/WindowsEvent.dart";
import "windows/WindowsProfile.dart";

class WindowsView extends StatefulWidget {
  const WindowsView({super.key});

  @override
  State<WindowsView> createState() => _WindowsViewState();
}

class _WindowsViewState extends State<WindowsView> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: GlobalThemData.lightThemeData,
      debugShowCheckedModeBanner: false,
      home: const _Tabs(),
    );
  }
}

class _Tabs extends StatefulWidget {
  const _Tabs({super.key});

  @override
  State<_Tabs> createState() => _TabState();
}

class _TabState extends State<_Tabs> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  int _currentIndex = 0;  // 存储选中了哪一个页面
  final List<Widget> _pages = [
    const WindowsHome(),
    const WindowsEvent(),
    const WindowsProfile(),
  ];
  final List<String> _pageName = [
    "主页",
    "活动",
    "个人中心"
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
      appBar: AppBar(
        title: Text(
            _pageName[_currentIndex],
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Row(
        children: [
          NavigationRail(
            onDestinationSelected: (int index) {
              setState(() {
                _currentIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            groupAlignment: 1,
            minWidth: 80,
            selectedIconTheme: IconThemeData(color: Theme.of(context).colorScheme.background),
            selectedLabelTextStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
            destinations: const <NavigationRailDestination>[
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 5, 0, 0),
                icon: Icon(Icons.home),
                label: Text("主页"),
              ),
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 5, 0, 0),
                icon: Icon(Icons.event),
                label: Text("活动"),
              ),
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 5, 0, 0),
                icon: Icon(Icons.person),
                label: Text("个人中心"),
              ),
            ],
            selectedIndex: _currentIndex,
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: _pages[_currentIndex],
          )
        ],
      ),
    );
  }
}

