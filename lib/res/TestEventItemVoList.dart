import '../pojo/vo/EventItemVo.dart';

/// TODO:接口实现前，这是活动页面的测试数据，接口将在V0.1.x 或 0.2.x实现

List<EventItemVo> testEventItemVoData = [
  EventItemVo(
      id: "1",
      title: "S1赛季巅峰赛",
      subTitle: "勇攀高峰",
      imageUrl: "https://www.itying.com/images/flutter/1.png"
  ),
  EventItemVo(
      id: "2",
      title:"早起打卡",
      subTitle: "每日打卡，朝气满满",
      remainingDays: 10,
      imageUrl: "https://www.itying.com/images/flutter/2.png"
  ),
  EventItemVo(
      id: "3",
      title:"测试数据",
      subTitle: "小于等于5天的活动，将标红",
      remainingDays: 5,
      imageUrl: "https://www.itying.com/images/flutter/3.png"
  ),
  EventItemVo(
      id: "3",
      title:"测试数据",
      subTitle: "长期活动，不显示剩余时间",
      imageUrl: "https://www.itying.com/images/flutter/4.png"
  ),
  EventItemVo(
      id: "3",
      title:"测试数据",
      subTitle: "测试活动、测试活动、测试活动",
      remainingDays: 14,
      imageUrl: "https://www.itying.com/images/flutter/5.png"
  ),
  // EventItemVo(
  //     id: "4",
  //     title:"没图的活动",
  //     subTitle: "测试活动、测试活动、测试活动",
  //     remainingDays: 100,
  // ),

];