import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:word_range_client/pojo/vo/UserVo.dart';
import 'package:word_range_client/viewModels/UserViewModel.dart';

import 'package:word_range_client/pages/PhoneView.dart';
import 'package:word_range_client/pages/PadView.dart';
import 'package:word_range_client/pages/WindowsView.dart';
import 'package:word_range_client/pages/general/RegisterView.dart';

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


  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(25),
        child: ListView(
          children: [
            const SizedBox(height: 20,),
            const Text("账号密码登录",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w600),),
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
            const SizedBox(height: 20,),
            const _LoginButton(),
            const SizedBox(height: 10,),
            const _RegisterButton(),
            const SizedBox(height: 5,),
            TextButton(
                onPressed: (){},
                child: const Text("我遇到了问题")
            ),
          ],
        ),
    );
  }
}



class _LoginButton extends StatefulWidget {
  const _LoginButton({super.key});

  @override
  State<_LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<_LoginButton> {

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
    return SizedBox(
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
    );
  }
}

class _RegisterButton extends StatefulWidget {
  const _RegisterButton({super.key});

  @override
  State<_RegisterButton> createState() => _RegisterButtonState();
}

class _RegisterButtonState extends State<_RegisterButton> {

  void toRegisterPage(){
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const RegisterView()));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 55,
      child: ElevatedButton(
        onPressed: toRegisterPage,
        style: ButtonStyle(
          shape: MaterialStateProperty.all(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)
              )
          ),
        ),
        child: const Text("还没有账号?立即注册",style: TextStyle(fontSize: 17),),
      ),
    );
  }
}



