import 'package:json_annotation/json_annotation.dart';

/// flutter packages pub run build_runner build

part "EventItemVo.g.dart";

@JsonSerializable()
class EventItemVo {


  ///ID 编号
  @JsonKey(name: "id")
  String id;

  ///活动剩余时间
  @JsonKey(name: "remainingDays")
  int? remainingDays;

  ///路由名称，页面的路由
  @JsonKey(name: "rountName")
  String? rountName;

  ///子标题，活动描述
  @JsonKey(name: "subTitle")
  String subTitle;

  ///标题，活动标题
  @JsonKey(name: "title")
  String title;

  EventItemVo({
    required this.id,
    this.remainingDays,
    this.rountName,
    required this.subTitle,
    required this.title,
  });

  factory EventItemVo.fromJson(Map<String, dynamic> json) => _$EventItemVoFromJson(json);

  Map<String, dynamic> toJson() => _$EventItemVoToJson(this);
}
