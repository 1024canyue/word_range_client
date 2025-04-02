// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'WordBookVo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WordBookVo _$WordBookVoFromJson(Map<String, dynamic> json) => WordBookVo(
      createTime: json['createTime'] as String?,
      description: json['description'] as String?,
      id: json['id'] as String?,
      name: json['name'] as String?,
      updateTime: json['updateTime'] as String?,
      wordCount: (json['wordCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$WordBookVoToJson(WordBookVo instance) =>
    <String, dynamic>{
      'createTime': instance.createTime,
      'description': instance.description,
      'id': instance.id,
      'name': instance.name,
      'updateTime': instance.updateTime,
      'wordCount': instance.wordCount,
    };
