import 'package:flutter/material.dart';


class BookListItem extends StatelessWidget {
  const BookListItem({super.key, required this.title, this.subTitle});

  final String title;
  final String? subTitle;


  @override
  Widget build(BuildContext context) {
    List<Widget> menu = [
      SizedBox(
        height: 21, width: 80,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero, // 移除内边距
          ),
          onPressed: (){},
          child: const Text("显示详情"),
        ),
      ),
      const SizedBox(width: 8,),
      SizedBox(
        height: 21, width: 80,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero, // 移除内边距
          ),
          onPressed: (){},
          child: const Text("切换"),
        ),
      ),
    ];

    return _ItemBody(
      title: title,
      subTitle: subTitle,
      textColor: Theme.of(context).colorScheme.primary,
      bgColor: Theme.of(context).colorScheme.secondary,
      menu: menu,
    );
  }
}



class SelectedBookCardItem extends StatelessWidget {
  const SelectedBookCardItem({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> menu = [
      Text(
        "您已选择",
        style: TextStyle(
            color: Theme.of(context).colorScheme.onSecondary,
          fontSize: 13
        ),
      )
    ];
    return Hero(
      tag: "SelectedBook",
        child: _ItemBody(
          title: "默认词书123",
          subTitle: "默认词书123,我是子标题",
          textColor: Theme.of(context).colorScheme.onSecondary,
          bgColor: Theme.of(context).colorScheme.primary,
          menu: menu,
        )
    );
  }
}

class _ItemBody extends StatelessWidget {
  const _ItemBody({super.key, required this.title, this.subTitle, required this.textColor, required this.bgColor, required this.menu});

  final String title;
  final String? subTitle;
  final Color textColor;
  final Color bgColor;
  final List<Widget> menu;


  @override
  Widget build(BuildContext context) {
    return Card(
        shape: RoundedRectangleBorder(              // 形状
            borderRadius: BorderRadius.circular(15)   // 圆角
        ),
        elevation: 3,
        color: bgColor,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(17, 12, 17, 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _BookName(
                textColor: textColor,
                title: title,
              ),
              _BookSubTitle(
                textColor: textColor,
                subTitle: subTitle,
              ),
              SizedBox.fromSize(size: const Size(0, 15),),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: menu,
              )
            ],
          ),
        )
    );
  }
}



class _BookName extends StatelessWidget {
  const _BookName({super.key, required this.textColor, required this.title});
  final Color textColor;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
          color: textColor,
          fontSize: MediaQuery.of(context).size.width / 22,
          fontWeight: FontWeight.w500
      ),
    );
  }
}

class _BookSubTitle extends StatelessWidget {
  const _BookSubTitle({super.key, required this.textColor, this.subTitle});
  final Color textColor;
  final String? subTitle;

  @override
  Widget build(BuildContext context) {
    return Text(
      subTitle != null ? subTitle! : "本书暂无子标题",
      style: TextStyle(
          color: textColor,
          fontSize: MediaQuery.of(context).size.width / 35,
          fontWeight: FontWeight.w500
      ),
    );
  }
}



