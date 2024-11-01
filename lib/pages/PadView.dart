import 'package:flutter/material.dart';
import "../config/GlobalThemData.dart";

// 安卓平板
import "pad/PadHome.dart";
import "pad/PadEvent.dart";
import "pad/PadProfile.dart";

class PadView extends StatefulWidget {
  const PadView({super.key});

  @override
  State<PadView> createState() => _PadViewState();
}

class _PadViewState extends State<PadView> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: GlobalThemData.lightThemeData,
      debugShowCheckedModeBanner: false,
      home: _Tabs(),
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
    const PadHome(),
    const PadEvent(),
    const PadProfile(),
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
      body: Row(
        children: [
          NavigationRail(
            onDestinationSelected: (int index) {
              setState(() {
                _currentIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            groupAlignment: 0,
            minWidth: 110,
            selectedIconTheme: IconThemeData(color: Theme.of(context).colorScheme.background),
            selectedLabelTextStyle: TextStyle(color: Theme.of(context).colorScheme.primary),
            destinations: const <NavigationRailDestination>[
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                icon: Icon(Icons.home),
                label: Text('主页'),
              ),
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                icon: Icon(Icons.event),
                label: Text('活动'),
              ),
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                icon: Icon(Icons.person),
                label: Text('个人中心'),
              ),
            ],
            selectedIndex: _currentIndex,
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: _pages[_currentIndex],
          )
        ],
      )
    );
  }
}



