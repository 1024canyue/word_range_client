import 'package:flutter/material.dart';
import 'package:word_range_client/pages/general/ApplicationInfo.dart';

class Features extends StatefulWidget {
  const Features({super.key});

  @override
  State<Features> createState() => _FeaturesState();
}

class _FeaturesState extends State<Features> {

  void toAppInfoPage(){
    Navigator.of(context).push(
        MaterialPageRoute(
            builder: (context) => const ApplicationInfo()
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children:  [
        _FeaturesItem(icon: Icons.video_camera_back,title: "我的视频",onPressed: (){},),
        _FeaturesItem(icon: Icons.access_time_filled,title: "浏览历史",onPressed: (){},),
        _FeaturesItem(icon: Icons.chat,title: "我的话题",onPressed: (){},),
        _FeaturesItem(icon: Icons.star,title: "我的收藏",onPressed: (){},),
        _FeaturesItem(icon: Icons.info,title: "关于APP",onPressed: toAppInfoPage,),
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