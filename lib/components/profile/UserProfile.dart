import 'package:flutter/material.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key, required this.userName, required this.userAvatarUrl, required this.userSignature});
  final String userName;
  final String userAvatarUrl;
  final String userSignature;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(userAvatarUrl),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userName,style: const TextStyle(fontSize: 31,fontWeight: FontWeight.w500),),
                    const SizedBox(height: 4,),
                    Text(
                      userSignature,
                      style: const TextStyle(
                          fontSize: 13,fontWeight: FontWeight.w300,
                          color: Colors.grey
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}