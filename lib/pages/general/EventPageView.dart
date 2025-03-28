import 'dart:io';

import 'package:flutter/material.dart';
import 'package:word_range_client/res/TestEventItemVoList.dart';
import 'package:word_range_client/widgets/general/Toastification.dart';

import '../../pojo/vo/EventItemVo.dart';
import '../../widgets/general/EventItems.dart';

class EventPageView extends StatelessWidget {
  const EventPageView({super.key});

  @override
  Widget build(BuildContext context) {
    if(Platform.isAndroid){
      return Scaffold(
        appBar: AppBar(
          title: const Text("活动"),
        ),
        body: const _EventPageViewBody(),
        floatingActionButton:SizedBox(
          width: 55,
          height: 55,
          child: FloatingActionButton(
            onPressed: (){
              Toastification toastification = Toastification(context: context);
              toastification.showSuccess("活动信息刷新成功");
            },
            child: Icon(
              Icons.refresh,
              size: 20,
              color: Theme.of(context).colorScheme.background,
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      );
    }
    return const Scaffold(
      body: _EventPageViewBody(),
    );
  }
}


class _EventPageViewBody extends StatelessWidget {
  const _EventPageViewBody({super.key});

  List<Widget> _initItems(){
    List<Widget> tempList = [];
    // tempList.add(WeeklyTrend());
    for(var i = 0; i < testEventItemVoData.length; i++){
      EventItemVo testEventItemVo = testEventItemVoData[i];
      tempList.add(
          EventItem(eventItemVo: testEventItemVo)
      );
    }

    return tempList;
  }

  @override
  Widget build(BuildContext context) {
    return GridView.extent(
      maxCrossAxisExtent: 600,
      childAspectRatio: 1.2/1,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      padding: const EdgeInsets.all(15),
      children: _initItems(),
    );
  }
}


