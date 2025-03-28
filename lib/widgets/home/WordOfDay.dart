import 'package:flutter/material.dart';

/// 主页的每日一词，到时候要调接口

class WordOfDay extends StatelessWidget {
  const WordOfDay(
      {
        super.key,
        this.word = "Error",
        this.translate = "错误、差错、失误",
        this.size = 45
      });

  final String word;
  final String translate;
  final double size;

  String getDate(){
    var year = DateTime.now().year;
    var month = DateTime.now().month;
    var day = DateTime.now().day;
    return "$year-$month-$day";
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 3 - 50,
      width: 550,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            word,
            style: TextStyle(fontSize: size, fontWeight: FontWeight.w500),
          ),
          Text(
            translate,
            style: TextStyle(fontSize: size - 20 , fontWeight: FontWeight.w300),
          ),
          Text(
            getDate(),
            style: TextStyle(fontSize: size - 35, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
