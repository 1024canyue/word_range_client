import "package:flutter/material.dart";
import 'package:word_range_client/pages/general/Exercise.dart';
// 组件
import 'package:word_range_client/widgets/home/Greetings.dart';
import 'package:word_range_client/widgets/home/StartButton.dart';
import 'package:word_range_client/widgets/home/WordOfDay.dart';


/// 手机端主页
class PhoneHome extends StatefulWidget {
  const PhoneHome({super.key});

  @override
  State<PhoneHome> createState() => _PhoneHomeState();
}

class _PhoneHomeState extends State<PhoneHome> {

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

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
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Greetings(),
            SizedBox(),
            WordOfDay(word: "emancipation",translate: "解放、释放",),
            SizedBox(height: 90,),
          ],
        ),
      ),
    );
  }
}
