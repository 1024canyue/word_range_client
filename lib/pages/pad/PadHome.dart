import "package:flutter/material.dart";
import 'PadPractice.dart';

class PadHome extends StatefulWidget {
  const PadHome({super.key});

  @override
  State<PadHome> createState() => _PadHomeState();
}

class _PadHomeState extends State<PadHome> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.all(35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _Greetings(),
            _Word(word: "emancipation",translate: "解放、释放",),
            _StartButton(),
            SizedBox(height: 10,)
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
      height: 130,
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
                style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 42),
              ),
            ],
          ),
          Text(
            greeting,
            style: const TextStyle(fontWeight: FontWeight.w200, fontSize: 23),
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
      width: 550,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            word,
            style: const TextStyle(
                fontSize: 68,
                fontWeight: FontWeight.w500
            ),
          ),
          Text(
            translate,
            style: const TextStyle(
                fontSize: 30,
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
      width: 320,
      child: ElevatedButton(
        onPressed: (){
          Navigator.of(context).push(
              MaterialPageRoute(
                  builder: (context) => const PadPractice()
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
