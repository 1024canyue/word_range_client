// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'EventItemVo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventItemVo _$EventItemVoFromJson(Map<String, dynamic> json) => EventItemVo(
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String?,
      remainingDays: (json['remainingDays'] as num?)?.toInt(),
      rountName: (json['rountName'] as num?)?.toInt(),
      subTitle: json['subTitle'] as String,
      title: json['title'] as String,
    );

Map<String, dynamic> _$EventItemVoToJson(EventItemVo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'imageUrl': instance.imageUrl,
      'remainingDays': instance.remainingDays,
      'rountName': instance.rountName,
      'subTitle': instance.subTitle,
      'title': instance.title,
    };
