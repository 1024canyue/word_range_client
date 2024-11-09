import 'package:flutter/material.dart';


class Practice extends StatelessWidget {
  const Practice({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: MediaQuery.of(context).size.height / 11,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _PracticeItem(
              title: "我的活动",
              color: Colors.orangeAccent.shade700,
              icon: Icons.favorite,
              onPressed: (){},
            ),
            _PracticeItem(
              title: "我的关注",
              color: Colors.lightBlueAccent.shade400,
              icon: Icons.star,
              onPressed: (){},
            ),
          ],
        )
    );
  }
}

class _PracticeItem extends StatelessWidget {
  const _PracticeItem({super.key, required this.title, required this.color, required this.icon, this.onPressed});

  final String title;
  final Color color;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width / 2) - (MediaQuery.of(context).size.width / 12),
      height: 200,
      child: ElevatedButton(
        style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(color),
            alignment: Alignment.centerLeft,
            shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)
                )
            )
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(icon,size: 35,color: Theme.of(context).colorScheme.background,),
            Text(
              title,
              style: TextStyle(
                  fontSize: 17,
                  color: Theme.of(context).colorScheme.background),
            )
          ],
        ),
      ),
    );
  }
}