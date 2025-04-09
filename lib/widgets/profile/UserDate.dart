import 'package:flutter/material.dart';

class UserData extends StatelessWidget {
  const UserData({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 90,
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _UserDataItem(title: "已注册",value: "12天"),
            _UserDataItem(title: "已过招",value: "123"),
            _UserDataItem(title: "已掌握",value: "32"),
          ]
      ),
    );
  }
}


class _UserDataItem extends StatelessWidget {
  const _UserDataItem({super.key, required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Text(value,style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w500,
              color: Colors.white
            ),
          ),
          const SizedBox(height: 5,),
          Text(title,style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w300,
              color: Colors.white
            )
          )
        ]
    );
  }
}