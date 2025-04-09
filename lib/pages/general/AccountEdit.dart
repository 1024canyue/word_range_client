import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:word_range_client/pages/general/AccountDeletionConfirmation.dart';
import 'package:word_range_client/pojo/vo/UserVo.dart';

class AccountEdit extends StatefulWidget {
  const AccountEdit({super.key});

  @override
  State<AccountEdit> createState() => _AccountEditState();
}

class _AccountEditState extends State<AccountEdit> {

  TextEditingController _nameController = TextEditingController();
  TextEditingController _signatureController = TextEditingController();

  void _toAccountDeletionConfirmationPage(){
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AccountDeletionConfirmation(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("编辑账户资料"),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          IconButton(
            onPressed: _toAccountDeletionConfirmationPage,
            icon: Hero(
                tag: "AccountDeletionConfirmation",
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    // 圆角
                    borderRadius: BorderRadius.circular(10),
                    color: Theme.of(context).colorScheme.error,
                  ),
                  child: const Icon(
                    Icons.delete_forever,
                    color: Colors.white,
                  ),
                )
            ),
          )
        ],
      ),
      body: _AccountEditBody(
        nameController: _nameController,
        signatureController: _signatureController,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigator.of(context).pop();
        },
        child: const Icon(Icons.check),
        backgroundColor: Colors.white,
      ),
    );
  }
}

class _AccountEditBody extends StatefulWidget {
  const _AccountEditBody({super.key, required this.nameController, required this.signatureController});

  final TextEditingController nameController;
  final TextEditingController signatureController;

  @override
  State<_AccountEditBody> createState() => _AccountEditBodyState();
}

class _AccountEditBodyState extends State<_AccountEditBody> {

  UserVo user = UserVo();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadLocalAccountData();
  }

  Future<void> _loadLocalAccountData() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString("currentUser");
    if (userJson != null) {
      setState(() {
        user = UserVo.fromJson(json.decode(userJson));
      });
    }
  }

  Widget _initImage(){
    return user.avatarUrl == "" || user.avatarUrl == null ?
    Hero(
        tag: "avatarImg",
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 3,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: const CircleAvatar(
            radius: 90,
            backgroundImage: AssetImage("assets/images/Default_head.png"),
          ),
        )
    ):
    Hero(
        tag: "avatarImg",
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 3,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: CircleAvatar(
            radius: 90,
            backgroundImage: NetworkImage(user.avatarUrl!),
          ),
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(10),
        color: Theme.of(context).colorScheme.primary,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(),
            _initImage(),
            SizedBox(
              height: 270,
                child: ListView(
                  children:  [
                    _EditCard(
                      nameController: widget.nameController,
                      signatureController: widget.signatureController
                    ),
                  ],
                )
            ),
            const SizedBox(),
            const SizedBox(),
          ],
        ),
      )
    );
  }
}

class _EditCard extends StatelessWidget {
  const _EditCard({super.key, required this.nameController, required this.signatureController});

  final TextEditingController nameController;
  final TextEditingController signatureController;


  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 5, 20, 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10,),
            const Text(
                "昵称",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                )
            ),
            const SizedBox(height: 10,),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "昵称",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 10,),
            const Text(
                "个性签名",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                )
            ),
            const SizedBox(height: 10,),
            TextField(
              controller: signatureController,
              decoration: InputDecoration(
                hintText: "个性签名",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            )

          ],
        ),
      )
    );
  }
}


