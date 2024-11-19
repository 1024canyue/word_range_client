import 'package:flutter/material.dart';

import 'package:word_range_client/pages/general/LoginView.dart';

class LoginButton extends StatefulWidget {
  const LoginButton({super.key});

  @override
  State<LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<LoginButton> {

  void toLoginPage(){
    Navigator.of(context).push(
        MaterialPageRoute(
            builder: (context) => const LoginView()
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.08,
      width: MediaQuery.of(context).size.width * 0.7,
      child: ElevatedButton(
        onPressed: toLoginPage,
        style: ButtonStyle(
            shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)
                )
            )
        ),
        child:  const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("立即登录",style: TextStyle(fontSize: 25),),
          ],
        ),
      ),
    );
  }
}

