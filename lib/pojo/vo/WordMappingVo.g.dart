// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'WordMappingVo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WordMappingVo _$WordMappingVoFromJson(Map<String, dynamic> json) =>
    WordMappingVo(
      bookId: json['bookId'] as String?,
      createTime: json['createTime'] as String?,
      example: json['example'] as String?,
      exampleTran: json['exampleTran'] as String?,
      id: json['id'] as String?,
      tran: json['tran'] as String?,
      updateTime: json['updateTime'] as String?,
      word: json['word'] as String?,
    );

Map<String, dynamic> _$WordMappingVoToJson(WordMappingVo instance) =>
    <String, dynamic>{
      'bookId': instance.bookId,
      'createTime': instance.createTime,
      'example': instance.example,
      'exampleTran': instance.exampleTran,
      'id': instance.id,
      'tran': instance.tran,
      'updateTime': instance.updateTime,
      'word': instance.word,
    };
