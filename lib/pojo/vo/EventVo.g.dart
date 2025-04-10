// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'EventVo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventVo _$EventVoFromJson(Map<String, dynamic> json) => EventVo(
      activityIntegral: (json['activityIntegral'] as num?)?.toInt(),
      detail: json['detail'] as String?,
      endDate: json['endDate'] as String?,
      id: json['id'] as String?,
      imageUrl: json['imageUrl'] as String?,
      rountName: json['rountName'] as String?,
      startDate: json['startDate'] as String?,
      subTitle: json['subTitle'] as String?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$EventVoToJson(EventVo instance) => <String, dynamic>{
      'activityIntegral': instance.activityIntegral,
      'detail': instance.detail,
      'endDate': instance.endDate,
      'id': instance.id,
      'imageUrl': instance.imageUrl,
      'rountName': instance.rountName,
      'startDate': instance.startDate,
      'subTitle': instance.subTitle,
      'title': instance.title,
    };
