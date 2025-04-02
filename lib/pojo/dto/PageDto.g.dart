// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'PageDto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PageDto _$PageDtoFromJson(Map<String, dynamic> json) => PageDto(
      list: json['list'] as List<dynamic>?,
      pages: (json['pages'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PageDtoToJson(PageDto instance) => <String, dynamic>{
      'list': instance.list,
      'pages': instance.pages,
      'total': instance.total,
    };
