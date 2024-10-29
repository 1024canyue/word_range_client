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
      home: _tab(),
    );
  }
}

class _tab extends StatefulWidget {
  const _tab({super.key});

  @override
  State<_tab> createState() => _tabState();
}

class _tabState extends State<_tab> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  int _currentIndex = 0;  // 存储选中了哪一个页面
  final List<Widget> _pages = [
    const PadHome(),
    const PadEvent(),
    const PadProfile(),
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
            destinations: const <NavigationRailDestination>[
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                icon: Icon(Icons.home,size: 40,),
                label: Text('Favorites'),
              ),
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                icon: Icon(Icons.event,size: 40,),
                label: Text('event'),
              ),
              NavigationRailDestination(
                padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                icon: Icon(Icons.person,size: 40,),
                label: Text('Profile'),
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



