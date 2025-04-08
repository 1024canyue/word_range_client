
import 'package:word_range_client/pojo/vo/EventVo.dart';

List<EventVo> testEventVoData = [
  EventVo(
      id: "1",
      title: "S1赛季巅峰赛",
      subTitle: "勇攀高峰",
      imageUrl: "https://www.itying.com/images/flutter/1.png"
  ),
  EventVo(
    id: "2",
    title:"没图的活动",
    subTitle: "要是后端传递无图数据，将展示默认图",
  ),
  EventVo(
      id: "3",
      title:"早起打卡",
      subTitle: "每日打卡，朝气满满",
      startDate: "2023-01-01",
      imageUrl: "https://www.itying.com/images/flutter/2.png"
  ),
  EventVo(
      id: "4",
      title:"测试数据",
      subTitle: "有时间的活动，将展示剩余天数",
      startDate: "2023-01-02",
      endDate: "2025-08-05",
      imageUrl: "https://www.itying.com/images/flutter/3.png"
  ),
  EventVo(
      id: "5",
      title:"测试数据2",
      subTitle: "小于等于5天的活动，将标红",
      startDate: "2023-01-02",
      endDate: DateTime.now().add(const Duration(days: 5)).toString(),
      imageUrl: "https://www.itying.com/images/flutter/4.png"
  )
];