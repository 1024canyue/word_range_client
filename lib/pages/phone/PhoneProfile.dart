import 'dart:convert';

import "package:flutter/material.dart";
import 'package:shared_preferences/shared_preferences.dart';

// 组件
import 'package:word_range_client/widgets/profile/TopButtons.dart';
import 'package:word_range_client/widgets/profile/UserProfile.dart';
import 'package:word_range_client/widgets/profile/UserDate.dart';
import 'package:word_range_client/widgets/profile/Practice.dart';
import 'package:word_range_client/widgets/profile/Features.dart';

import '../../pojo/vo/UserVo.dart';

class PhoneProfile extends StatefulWidget {
  const PhoneProfile({super.key});

  @override
  State<PhoneProfile> createState() => _PhoneProfileState();
}

class _PhoneProfileState extends State<PhoneProfile> {
  String name = "";
  String signature = "";
  String avatarUrl = "";

  @override
  void initState() {
    super.initState();
    // 组件初始化时尝试解析用户信息
    _updateUserData();
  }

  Future<void> _updateUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString("currentUser");
    if (userJson != null) {
      UserVo user = UserVo.fromJson(json.decode(userJson));
      setState(() {
        name = user.name!;
        signature = user.signature?? "这人很懒，没留下签名";
        avatarUrl = user.avatarUrl?? "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TopButtons(),
                UserProfile(
                  userName: name,
                  userAvatarUrl: avatarUrl,
                  userSignature: signature,
                )
              ],
            ),
          ),
          const SizedBox(height: 10,),
          const UserData(),
          const SizedBox(height: 10,),
          const Practice(),
          const SizedBox(height: 10,),
          const Expanded(
              child: Features()
          ),
          const SizedBox(height: 10,),
        ],
      ),
    );
  }
}