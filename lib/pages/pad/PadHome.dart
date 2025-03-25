import "package:flutter/material.dart";
// 组件
import 'package:word_range_client/widgets//home/Greetings.dart';
import 'package:word_range_client/widgets/home/StartButton.dart';
import 'package:word_range_client/widgets/home/WordOfDay.dart';

import '../general/Exercise.dart';


class PadHome extends StatefulWidget {
  const PadHome({super.key});

  @override
  State<PadHome> createState() => _PadHomeState();
}

class _PadHomeState extends State<PadHome> {

  void toPracticePage(){
    Navigator.of(context).push(
        MaterialPageRoute(
            builder: (context) => const Exercise()
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: StartButton(onPressed: toPracticePage,),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: const Padding(
        padding: EdgeInsets.all(35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Greetings(),
            WordOfDay(word: "emancipation",translate: "解放、释放",size: 70,),
            SizedBox()
          ],
        ),
      ),
    );
  }
}
