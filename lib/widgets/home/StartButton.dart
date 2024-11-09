import 'package:flutter/material.dart';

class StartButton extends StatelessWidget {
  const StartButton(
      {
        super.key,
        this.width = 320,
        this.height = 70,
        this.title = "让我们开始练习",
        this.onPressed
      });

  final double width;
  final double height;
  final String title;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.background,
        child:Text(
          title,
          style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400
          ),
        ),
      ),
    );
  }
}
