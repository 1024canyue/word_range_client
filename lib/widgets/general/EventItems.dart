import 'package:flutter/material.dart';
import 'package:word_range_client/pojo/vo/EventItemVo.dart';

import '../../pages/general/EventDetailView.dart';

class EventItem extends StatefulWidget {
  const EventItem({super.key, required this.eventItemVo,});

  final EventItemVo eventItemVo;


  @override
  State<EventItem> createState() => _EventItemState();
}

class _EventItemState extends State<EventItem> {

  Widget _initRemainingDaysTips(){
    int? remainingDays = widget.eventItemVo.remainingDays;
    if(remainingDays != null){
      return _RemainingDaysTips(remainingDay: remainingDays);
    }
    return const SizedBox();
  }

  DecorationImage _initImage(){
    return widget.eventItemVo.imageUrl == null ?
    const DecorationImage(
        fit: BoxFit.cover,
        image: AssetImage("assets/images/Default_event_picture.png")
    ):
    DecorationImage(
        fit: BoxFit.cover,
        image: NetworkImage(widget.eventItemVo.imageUrl!)
    );
  }

  void toEventDetailPage(){
    // TODO:到时候这里 判断也没有 rountName，决定跳转到哪个页面
    Navigator.of(context).push(
        MaterialPageRoute(
            builder: (context) => EventDetailView(eventItemVo: widget.eventItemVo,)
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(              // 形状
          borderRadius: BorderRadius.circular(15)   // 圆角
      ),
      elevation: 3,
      child: InkWell(
        onTap: toEventDetailPage,
        child: Column(
          children: [
            Stack(
              children: [
                Hero(
                    tag: "event_${widget.eventItemVo.id}_image",
                    child: AspectRatio(
                      aspectRatio: 16/9,   // 16:9
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            image: _initImage()
                        ),
                      ),
                    )
                ),
                _initRemainingDaysTips(),
              ],
            ),
            ListTile(
              title: Text(
                widget.eventItemVo.title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text("-- ${widget.eventItemVo.subTitle}"),
            )
          ],
        ),
      )
    );
  }
}

/// 剩余天数的提示
// 后续它应该是有状态的
class _RemainingDaysTips extends StatelessWidget {
  const _RemainingDaysTips({super.key, required this.remainingDay});

  final int remainingDay;

  @override
  Widget build(BuildContext context) {
    return Positioned(
        bottom: 10,
        right: 10,
        child: Container(
          width: 88,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: remainingDay <= 5 ?
            Theme.of(context).colorScheme.error:
            Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            "剩余$remainingDay天",
            style: TextStyle(
                color: Theme.of(context).colorScheme.background
            ) ,
          ),
        )
    );
  }
}


class WeeklyTrend extends StatelessWidget {
  const  WeeklyTrend({super.key});



  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15)
      ),
      elevation: 3,
      child: const SizedBox(
        height: 20,
        child: Column(
          children: [
            Text("假装这里有周趋势图")
          ]
        )
      ),
    );
  }
}






