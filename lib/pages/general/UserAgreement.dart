import 'package:flutter/material.dart';

class UserAgreement extends StatelessWidget {
  const UserAgreement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("用户协议"),
      ),
      body: const _UserAgreementBody(),
    );
  }
}

class _UserAgreementBody extends StatelessWidget {
  const _UserAgreementBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      child: const Column(
        children: [
          Expanded(
            child: _AgreementText(),
          ),
          SizedBox(height: 15,),
          _backButton()
        ],
      ),
    );
  }
}

class _AgreementText extends StatelessWidget {
  const _AgreementText({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListView(
        children: const [
          Text(
            """
  在修改本项目时，您可基于本页面向用户展示用户协议内容。
  让我来举个例子，请将本页的文本换成您实际的协议内容。
  本项目基于Apache-2.0协议开源，您可以自由的复制、修改、分发本软件。
  但是，如果您在项目中使用了本项目的代码，那么您必须在使用中明示的声明，并且您必须遵守本软件所使用的协议。
  版权归属：本软件的版权归原始作者及贡献者所有。您在复制、修改或分发本软件时，必须保留原始版权信息，包括但不限于版权声明、作者姓名、贡献者名单等。
  无担保声明：本软件按“现状”提供，不提供任何形式的担保，无论是明示的还是暗示的。原始作者及贡献者对因使用本软件而产生的任何直接、间接、偶然、特殊或后果性损害不承担任何责任。
  修改与衍生作品：如果您对本软件进行修改或创建衍生作品，您必须以与原始软件相同的方式（即Apache-2.0协议）发布这些修改或衍生作品，并明确标注所做的修改或添加的内容。
  专利与非专利权利：从贡献者处获得许可的专利或非专利权利，将按照贡献者提供的许可条款授予用户。如果没有提供特定的许可条款，则默认不授予任何专利或非专利权利的许可。
  遵守法律：您在复制、修改或分发本软件时，必须遵守所有适用的法律法规，包括但不限于版权法、商标法和出口管制法规。
  终止：如果您未能遵守本协议的任何条款，原始作者及贡献者有权在书面通知您后立即终止您的许可。终止后，您必须立即停止使用本软件，并销毁所有已复制、修改或分发的副本。
  争议解决：因本协议引起的或与本协议有关的任何争议，应首先通过友好协商解决。如果协商不成，任何一方均可将争议提交至有管辖权的法院进行诉讼。
  完整协议：本协议构成您与原始作者及贡献者之间关于本软件的完整协议，取代之前所有口头或书面的沟通、理解或协议。
  第三方受益者：本协议中的任何条款均不得解释为对除您和原始作者及贡献者之外的任何第三方赋予权利或补救措施。
  通知：所有与本协议有关的通知必须以书面形式发出，并送达至本协议指定的地址或电子邮件地址。
""",
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}

class _backButton extends StatefulWidget {
  const _backButton({super.key});

  @override
  State<_backButton> createState() => _backButtonState();
}

class _backButtonState extends State<_backButton> {

  void toBack(){
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: toBack,
        style: ButtonStyle(
          shape: MaterialStateProperty.all(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
              )
          ),
        ),
        child: const Text("返回上一页",style: TextStyle(fontSize: 16),),
      ),
    );
  }
}



