import 'package:flutter/material.dart';


class EventItems extends StatefulWidget {
  const EventItems({super.key});

  @override
  State<EventItems> createState() => _EventItemsState();
}

class _EventItemsState extends State<EventItems> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}


class _EventItem extends StatefulWidget {
  const _EventItem({super.key, required this.imgPath, required this.title, required this.subTitle, this.remainingDays, this.rountName});

  final String imgPath;
  final String title;
  final String subTitle;
  final int? remainingDays;
  final int? rountName;


  @override
  State<_EventItem> createState() => _EventItemState();
}

class _EventItemState extends State<_EventItem> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}



