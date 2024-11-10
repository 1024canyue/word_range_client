import 'package:flutter/material.dart';

class WelcomeTitle extends StatelessWidget {
  const WelcomeTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hi 欢迎你",
            style: TextStyle(
                fontSize: 25,
                color: Colors.white
            ),
          ),
          Text(
            "让我们开启精彩的旅程吧",
            style: TextStyle(
                fontSize: 25,
                color: Colors.white
            ),
          )
        ],
      ),
    );
  }
}
