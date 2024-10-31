import "package:flutter/material.dart";

// 组件
import 'package:word_range_client/components/profile/TopButtons.dart';
import 'package:word_range_client/components/profile/UserProfile.dart';
import 'package:word_range_client/components/profile/UserDate.dart';
import 'package:word_range_client/components/profile/Practice.dart';
import 'package:word_range_client/components/profile/Features.dart';

class PhoneProfile extends StatefulWidget {
  const PhoneProfile({super.key});

  @override
  State<PhoneProfile> createState() => _PhoneProfileState();
}

class _PhoneProfileState extends State<PhoneProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopButtons(),
                UserProfile(
                  userName: "游客123",
                  userAvatarUrl: "https://blog.canyue.top/upload/%E5%A4%B4%E5%83%8F.jpg",
                  userSignature: "人生若只如初见",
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