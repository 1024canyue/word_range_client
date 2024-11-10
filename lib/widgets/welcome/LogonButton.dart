import 'package:flutter/material.dart';

class LogonButton extends StatelessWidget {
  const LogonButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      width: 300,
      child: ElevatedButton(
        onPressed: (){},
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
            Text("注册账号",style: TextStyle(fontSize: 25),),
          ],
        ),
      ),
    );
  }
}
