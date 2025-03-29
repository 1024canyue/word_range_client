import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:word_range_client/pojo/vo/WordBookVo.dart';


class BookListItem extends StatelessWidget {
  const BookListItem({super.key, required this.wordBookVo});

  final WordBookVo wordBookVo;


  @override
  Widget build(BuildContext context) {
    List<Widget> menu = [
      _InfoButton(id: wordBookVo.id!,),
      const SizedBox(width: 8,),
      _ChangeButton(wordBookVo: wordBookVo,),
    ];

    return _ItemBody(
      title: wordBookVo.name!,
      subTitle: wordBookVo.description,
      textColor: Theme.of(context).colorScheme.primary,
      bgColor: Theme.of(context).colorScheme.secondary,
      menu: menu,
    );
  }
}



class SelectedBookCardItem extends StatelessWidget {
  const SelectedBookCardItem({super.key});

  double getResponsiveFontSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1300) return 18;
    if (width > 800) return 17;
    return 16;
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> menu = [
      Text(
        "您已选择",
        style: TextStyle(
            color: Theme.of(context).colorScheme.onSecondary,
          fontSize: getResponsiveFontSize(context)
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              const SizedBox(),   // 这只是几个占位用的
              const SizedBox(),
              const SizedBox(),
              const SizedBox(),
              const SizedBox(),
              const SizedBox(),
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

  double getResponsiveFontSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1300) return 20;
    if (width > 800) return 19;
    return 17;
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
          color: textColor,
          fontSize: getResponsiveFontSize(context),
          fontWeight: FontWeight.w500
      ),
    );
  }
}

class _BookSubTitle extends StatelessWidget {
  const _BookSubTitle({super.key, required this.textColor, this.subTitle});
  final Color textColor;
  final String? subTitle;

  double getResponsiveFontSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1300) return 18;
    if (width > 800) return 16;
    return 14;
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      subTitle != null ? subTitle! : "本书暂无子标题",
      style: TextStyle(
          color: textColor,
          fontSize: getResponsiveFontSize(context),
          fontWeight: FontWeight.w300
      ),
    );
  }
}

class _InfoButton extends StatefulWidget {
  const _InfoButton({super.key, required this.id});
  final String id;

  @override
  State<_InfoButton> createState() => _InfoButtonState();
}

class _InfoButtonState extends State<_InfoButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 21, width: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero, // 移除内边距
        ),
        onPressed: (){},
        child: const Text("详情"),
      ),
    );
  }
}

class _ChangeButton extends StatefulWidget {
  const _ChangeButton({super.key, required this.wordBookVo});
  final WordBookVo wordBookVo;

  @override
  State<_ChangeButton> createState() => _ChangeButtonState();
}

class _ChangeButtonState extends State<_ChangeButton> {

  Future<void> _changeBook() async {
    final prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(widget.wordBookVo.toJson());
    prefs.setString("selectBook", jsonString);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 21, width: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero, // 移除内边距
            backgroundColor: Theme.of(context).colorScheme.primary
        ),
        onPressed: (){
          _changeBook();
        },
        child: Text(
          "切换",
          style: TextStyle(color: Theme.of(context).colorScheme.onSecondary ),
        ),
      ),
    );;
  }
}



