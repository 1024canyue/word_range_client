import "package:flutter/material.dart";

import 'PhonePractice.dart';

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


  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _Greetings(),
            SizedBox(height: 5,),
            _Word(word: "emancipation",translate: "解放、释放",),
            _StartButton(),
            SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}

class _Greetings extends StatelessWidget {
  const _Greetings({super.key,this.name = "游客1234", this.greeting = "美好的一天从这里开始"});

  final String name;
  final String greeting;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Hi ",
                style: TextStyle(
                    fontWeight: FontWeight.w400, fontSize: 25,
                    color: Theme.of(context).primaryColor
                ),
              ),
              Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 32),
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

class _Word extends StatelessWidget {
  const _Word({super.key, this.word = "Error", this.translate = "错误、差错、失误"});

  final String word;
  final String translate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: 350,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            word,
            style: const TextStyle(
              fontSize: 45,
              fontWeight: FontWeight.w500
            ),
          ),
          Text(
            translate,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w300
            ),
          ),
        ],
      ),
    );
  }
}

class _StartButton extends StatelessWidget {
  const _StartButton({super.key, this.title = "开始练习"});
  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 260,
      child: ElevatedButton(
        onPressed: (){
          Navigator.of(context).push(
              MaterialPageRoute(
                  builder: (context) => const PhonePractice()
              )
          );
        },
        style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(
                Theme.of(context).primaryColor
            ),
            foregroundColor: MaterialStateProperty.all(
                Theme.of(context).dialogBackgroundColor
            ),
            overlayColor:  MaterialStateProperty.all(
                Theme.of(context).colorScheme.onPrimary
            ),
            shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22)
                )
            )
        ) ,
        child: Text(
          title,
          style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w300
          ),
        ),
      ),
    );
  }
}
