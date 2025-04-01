// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'WordQuery.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WordQuery _$WordQueryFromJson(Map<String, dynamic> json) => WordQuery(
      bookId: json['bookId'] as String?,
      isAsc: json['isAsc'] as bool?,
      pageNo: (json['pageNo'] as num?)?.toInt(),
      pageSize: (json['pageSize'] as num?)?.toInt(),
      sort: json['sort'] as String?,
      word: json['word'] as String?,
    );

Map<String, dynamic> _$WordQueryToJson(WordQuery instance) => <String, dynamic>{
      'bookId': instance.bookId,
      'isAsc': instance.isAsc,
      'pageNo': instance.pageNo,
      'pageSize': instance.pageSize,
      'sort': instance.sort,
      'word': instance.word,
    };
