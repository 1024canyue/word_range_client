import 'package:freezed_annotation/freezed_annotation.dart';

part 'ConditionVo.g.dart';

///ConditionVo
@JsonSerializable()
class ConditionVo {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "name")
  String? name;

  ConditionVo({
    this.id,
    this.name,
  });

  factory ConditionVo.fromJson(Map<String, dynamic> json) => _$ConditionVoFromJson(json);

  Map<String, dynamic> toJson() => _$ConditionVoToJson(this);
}
