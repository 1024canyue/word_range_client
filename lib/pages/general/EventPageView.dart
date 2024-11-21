import 'dart:io';
import 'package:flutter/material.dart';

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
      );
    }
    return const Scaffold(
      body: _EventPageViewBody(),
    );
  }
}


class _EventPageViewBody extends StatelessWidget {
  const _EventPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.extent(
        maxCrossAxisExtent: 600,
      childAspectRatio: 1.3/1,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      padding: const EdgeInsets.all(15),
      children: [
        EventItems(),
        Placeholder(),
        Placeholder(),
        Placeholder(),
      ],
    );
  }
}


