// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'PageDtoEventVo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageDtoEventVo _$PageDtoEventVoFromJson(Map<String, dynamic> json) =>
    PageDtoEventVo(
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => EventVo.fromJson(e as Map<String, dynamic>))
          .toList(),
      pages: (json['pages'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PageDtoEventVoToJson(PageDtoEventVo instance) =>
    <String, dynamic>{
      'list': instance.list,
      'pages': instance.pages,
      'total': instance.total,
    };
