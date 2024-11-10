import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:word_range_client/pojo/vo/UserVo.dart';
import 'package:word_range_client/viewModels/UserViewModel.dart';

import 'package:word_range_client/pages/PhoneView.dart';
import 'package:word_range_client/pages/PadView.dart';
import 'package:word_range_client/pages/WindowsView.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("登录"),
      ),
      body: const _LoginViewBody(),
    );
  }
}


class _LoginViewBody extends StatefulWidget {
  const _LoginViewBody({super.key});

  @override
  State<_LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<_LoginViewBody> {

  void checkLogin(){
    UserViewModel userViewModel = UserViewModel();
    UserVo userVo = UserVo(id: "001",name: "测试用户",phone: "13255911234",signature: "1234");
    userViewModel.saveCurrentUserToLocalStorage(jsonEncode(userVo.toJson()));
    toHomePage();
  }

  void toHomePage(){
    if(Platform.isAndroid){
      final bool isMobileLayout = MediaQuery.of(context).size.width < 600;
      if(isMobileLayout){
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const PhoneView()));
      }else{
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const PadView()));
      }
    }else{   // 目前只支持安卓、Windows
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const WindowsView()));
    }
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(25),
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("账号密码登录",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w600),),
            const SizedBox(height: 40,),
            const TextField(
              decoration: InputDecoration(
                labelText: "账户",
                hintText: "请输入您注册时的手机号",
                prefixIcon: Icon(Icons.people),
                enabledBorder: UnderlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12,),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                  labelText: "密码",
                  hintText: "请输入密码",
                  prefixIcon: Icon(Icons.key),
                  enabledBorder: UnderlineInputBorder(),
              ),
            ),
            const SizedBox(height: 5,),
            TextButton(
                onPressed: (){},
                child: const Text("遇到问题?")
            ),
            const SizedBox(height: 10,),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 55,
              child: ElevatedButton(
                onPressed: checkLogin,
                style: ButtonStyle(
                  shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)
                      )
                  ),
                  backgroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.primary),
                  foregroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.background),
                  overlayColor: MaterialStateProperty.all(Theme.of(context).colorScheme.onPrimary),
                ),
                child: const Text("登录",style: TextStyle(fontSize: 20),),
              ),
            )
          ],
        ),
    );
  }
}
