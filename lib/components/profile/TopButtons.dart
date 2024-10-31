import 'package:flutter/material.dart';

class TopButtons extends StatelessWidget {
  const TopButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _TopButtonItem(icon: Icons.output,onPressed: (){},),
          _TopButtonItem(icon: Icons.settings,onPressed: (){},),
        ],
      ),
    );
  }
}

class _TopButtonItem extends StatelessWidget {
  const _TopButtonItem({super.key, required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,width: 50,
      child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon)
      ),
    );
  }
}
