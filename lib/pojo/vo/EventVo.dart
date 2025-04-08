import 'package:freezed_annotation/freezed_annotation.dart';

part 'EventVo.g.dart';

///EventVo
@JsonSerializable()
class EventVo {
  @JsonKey(name: "activityIntegral")
  int? activityIntegral;
  @JsonKey(name: "detail")
  String? detail;
  @JsonKey(name: "endDate")
  String? endDate;
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "imageUrl")
  String? imageUrl;
  @JsonKey(name: "rountName")
  String? rountName;
  @JsonKey(name: "startDate")
  String? startDate;
  @JsonKey(name: "subTitle")
  String? subTitle;
  @JsonKey(name: "title")
  String? title;

  EventVo({
    this.activityIntegral,
    this.detail,
    this.endDate,
    this.id,
    this.imageUrl,
    this.rountName,
    this.startDate,
    this.subTitle,
    this.title,
  });

  factory EventVo.fromJson(Map<String, dynamic> json) => _$EventVoFromJson(json);

  Map<String, dynamic> toJson() => _$EventVoToJson(this);
}