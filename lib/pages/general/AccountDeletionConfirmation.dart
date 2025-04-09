import 'dart:async';

import 'package:flutter/material.dart';

class AccountDeletionConfirmation extends StatefulWidget {
  const AccountDeletionConfirmation({super.key});

  @override
  State<AccountDeletionConfirmation> createState() => _AccountDeletionConfirmationState();
}

class _AccountDeletionConfirmationState extends State<AccountDeletionConfirmation> {
  bool _isButtonEnabled = false;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    // 5秒后启用按钮
    _timer = Timer(const Duration(seconds: 5), () {
      setState(() {
        _isButtonEnabled = true;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
            '账户注销确认',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
        ),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
      body: Hero(
          tag: "AccountDeletionConfirmation",
          child: Container(
            width: double.infinity,
            color: Theme.of(context).colorScheme.error,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "⚠️",
                  style: TextStyle(
                    fontSize: 80,
                  ),
                ),
                Text(
                  "警告",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.yellow,
                  )
                ),
                Text(
                  '注销账户将永久删除所有数据且不可恢复',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.yellow,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  '请慎重考虑后继续',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.yellow,
                  ),
                  textAlign: TextAlign.center,
                )
              ],
            ),
          )
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        width: MediaQuery.of(context).size.width * 0.85,
        child: FloatingActionButton(
          tooltip: '注销账户',
          onPressed: _isButtonEnabled
              ? () {
            // 执行销户操作
            Navigator.pop(context); // 返回上一页
          }
              : null,
          backgroundColor: _isButtonEnabled ? Colors.yellow : Colors.grey,
          child: Text(
            _isButtonEnabled ?
            "我已了解风险，确定消除账户所有信息":
            "请等待5秒，详细阅读上方文字",
            style: const TextStyle(
              fontSize: 17,
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
