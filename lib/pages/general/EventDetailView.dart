import 'package:flutter/material.dart';

import '../../pojo/vo/EventItemVo.dart';
import '../../res/TestEventDetaiData.dart';
import '../../widgets/general/Toastification.dart';

class EventDetailView extends StatelessWidget {
  const EventDetailView({super.key, required this.eventItemVo});

  final EventItemVo eventItemVo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(eventItemVo.title),
        ),
        body: EventDetailViewBody(eventItemVo: eventItemVo,),
        floatingActionButton: SizedBox(
          width: MediaQuery.of(context).size.width * 0.55,
          height: 50,
          child: FloatingActionButton(
            onPressed: (){
              Toastification toastification = Toastification(context: context);
              toastification.showSuccess("这里就当参加成功了");
            },
            child: Text(
              "立即参加",
              style: TextStyle(
                  fontSize: 17,
                  color: Theme.of(context).colorScheme.background
              ),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class EventDetailViewBody extends StatelessWidget {
  const EventDetailViewBody({super.key, required this.eventItemVo});

  final EventItemVo eventItemVo;

  Image _initImage(){
    return eventItemVo.imageUrl == null ?
        Image.asset("assets/images/Default_event_picture.png",fit: BoxFit.cover,):
        Image.network(eventItemVo.imageUrl!,fit: BoxFit.cover,);
  }

  Widget _initRemainingDaysTips(){
    int? remainingDays = eventItemVo.remainingDays;
    if(remainingDays != null){
      return _RemainingDaysTips(remainingDay: remainingDays);
    }
    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width,
          height: 250,
          child: Hero(
            tag: "event_${eventItemVo.id}_image",
            child: _initImage(),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(14),
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(eventItemVo.title,style: const TextStyle(fontSize: 26,fontWeight: FontWeight.w600),),
                      Text(eventItemVo.subTitle,style: const TextStyle(fontSize: 17),),
                    ],
                  ),
                  _initRemainingDaysTips(),
                ],
              ),
              const SizedBox(
                height: 20,
                child: Divider(
                  height: 1.0,
                  color: Colors.black54,
                ),
              ),
              Text(
                TestEventDetaiData(),
                style: const TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
        const SizedBox(height: 75,)
      ],
    );
  }
}

class _RemainingDaysTips extends StatelessWidget {
  const _RemainingDaysTips({super.key, required this.remainingDay});

  final int remainingDay;

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

