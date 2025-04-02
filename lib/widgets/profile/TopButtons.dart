import "dart:io";

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import "package:word_range_client/pages/PadView.dart";
// 页面布局
import "package:word_range_client/pages/PhoneView.dart";
import "package:word_range_client/pages/WindowsView.dart";

class TopButtons extends StatelessWidget {
  const TopButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const _LogoutButton(),
          _TopButtonItem(icon: Icons.settings,onPressed: (){},),
        ],
      ),
    );
  }
}

class _LogoutButton extends StatefulWidget {
  const _LogoutButton({super.key});

  @override
  State<_LogoutButton> createState() => _LogoutButtonState();
}

class _LogoutButtonState extends State<_LogoutButton> {

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove("currentUser");
    prefs.remove("token");
    prefs.remove("password");
    prefs.remove("phone");
    prefs.remove("selectBook");
    _toWelcomePage();
  }

  void _toWelcomePage(){
    if(Platform.isAndroid){
      final bool isMobileLayout = MediaQuery.of(context).size.width < 600;
      if(isMobileLayout){
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const PhoneView()));
      }else{
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const PadView()));
      }
    }else{   // 目前只支持安卓、Windows
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const WindowsView()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return _TopButtonItem(
      icon: Icons.logout,
      onPressed: _logout,
    );
  }
}


class _TopButtonItem extends StatelessWidget {
  const _TopButtonItem({super.key, required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,width: 50,
      child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon)
      ),
    );
  }
}
