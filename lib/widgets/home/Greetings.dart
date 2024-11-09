import 'package:flutter/material.dart';

class Greetings extends StatelessWidget {
  const Greetings(
      {
        super.key,
        this.name = "游客1234",
        this.greeting = "美好的一天从这里开始",
        this.userNameSize = 37.0,
        this.greetingSize = 19.0
      });

  final String name;
  final String greeting;
  final double userNameSize;
  final double greetingSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Hi ",
                style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: userNameSize - 10,
                    color: Theme.of(context).primaryColor),
              ),
              Text(
                name,
                style:
                  TextStyle(fontWeight: FontWeight.w500, fontSize: userNameSize),
              ),
            ],
          ),
          Text(
            greeting,
            style: const TextStyle(fontWeight: FontWeight.w200, fontSize: 19),
          ),
        ],
      ),
    );
  }
}
