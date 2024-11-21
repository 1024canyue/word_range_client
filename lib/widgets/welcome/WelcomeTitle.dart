import 'package:flutter/material.dart';

class WelcomeTitle extends StatelessWidget {
  const WelcomeTitle({super.key});

  bool isMobileLayout(BuildContext context){
    return MediaQuery.of(context).size.width < 600;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hi 欢迎你",
            style: TextStyle(
                fontSize: isMobileLayout(context)?26:50,
                color: Colors.white
            ),
          ),
          Text(
            "让我们拥抱梵高的星空",
            style: TextStyle(
                fontSize: isMobileLayout(context)?20:29,
                color: Colors.white
            ),
          ),
          Text(
            "用星辉点亮旅程",
            style: TextStyle(
                fontSize: isMobileLayout(context)?20:29,
                color: Colors.white
            ),
          ),

        ],
      ),
    );
  }
}
