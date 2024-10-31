import "package:flutter/material.dart";

class PadProfile extends StatefulWidget {
  const PadProfile({super.key});

  @override
  State<PadProfile> createState() => _PadProfileState();
}

class _PadProfileState extends State<PadProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TopButtons(),
                _UserProfile(
                  userName: "游客123",
                  userAvatarUrl: "https://blog.canyue.top/upload/%E5%A4%B4%E5%83%8F.jpg",
                  userSignature: "人生若只如初见",
                )
              ],
            ),
          ),
          const SizedBox(height: 10,),
          const _UserData(),
          const SizedBox(height: 10,),
          const _Practice(),
          const SizedBox(height: 10,),
          const Expanded(
              child: _Features()
          ),
          const SizedBox(height: 10,),
        ],
      ),
    );
  }
}

class _TopButtons extends StatelessWidget {
  const _TopButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _TopButtonItem(icon: Icons.output,onPressed: (){},),
        _TopButtonItem(icon: Icons.settings,onPressed: (){},),
      ],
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


class _UserProfile extends StatelessWidget {
  const _UserProfile({super.key, required this.userName, required this.userAvatarUrl, required this.userSignature});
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

class _UserData extends StatelessWidget {
  const _UserData({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 90,
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _UserDataItem(title: "已坚持",value: "12天"),
            _UserDataItem(title: "已过招",value: "123"),
            _UserDataItem(title: "已掌握",value: "32"),
          ]
      ),
    );
  }
}

class _UserDataItem extends StatelessWidget {
  const _UserDataItem({super.key, required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Text(value,style: const TextStyle(fontSize: 27,fontWeight: FontWeight.w500),),
          const SizedBox(height: 5,),
          Text(title,style: const TextStyle(fontSize: 15,fontWeight: FontWeight.w300))
        ]
    );
  }
}

class _Practice extends StatelessWidget {
  const _Practice({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 80,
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
      width: 500,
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
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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

class _Features extends StatelessWidget {
  const _Features({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children:  [
        _FeaturesItem(icon: Icons.video_camera_back,title: "我的视频",onPressed: (){},),
        _FeaturesItem(icon: Icons.access_time_filled,title: "浏览历史",onPressed: (){},),
        _FeaturesItem(icon: Icons.chat,title: "我的话题",onPressed: (){},),
        _FeaturesItem(icon: Icons.star,title: "我的收藏",onPressed: (){},),
        _FeaturesItem(icon: Icons.info,title: "关于APP",onPressed: (){},),
      ],
    );
  }
}


class _FeaturesItem extends StatelessWidget {
  const _FeaturesItem({super.key, required this.icon, required this.title, this.onPressed});

  final IconData icon;
  final String title;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 13, 0, 0),
      child: MaterialButton(
        onPressed: onPressed,
        child: ListTile(
          leading: Icon(icon,size: 27,),
          title: Text(title,style: const TextStyle(fontSize: 17),),
        ),
      ),
    );
  }
}
