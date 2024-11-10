import 'package:flutter/material.dart';
// 元素
import 'package:word_range_client/widgets/welcome/WelcomeTitle.dart';
import 'package:word_range_client/widgets/welcome/LoginButton.dart';
import 'package:word_range_client/widgets/welcome/LogonButton.dart';

class GeneralWelcome extends StatelessWidget {
  const GeneralWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onPrimary,
      body: const SafeArea(
        child: WelcomeBody(),
      ),
    );
  }
}

class WelcomeBody extends StatelessWidget {
  const WelcomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          WelcomeTitle(),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              LoginButton(),
              SizedBox(height: 20,),
              LogonButton()
            ],
          )
        ],
      ),
    );
  }
}
