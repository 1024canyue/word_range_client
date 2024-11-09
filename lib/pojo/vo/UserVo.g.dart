// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'UserVo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserVo _$UserVoFromJson(Map<String, dynamic> json) => UserVo(
      avatarUrl: json['avatarUrl'] as String?,
      id: json['id'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      registerDate: json['registerDate'] as String?,
      signature: json['signature'] as String?,
    );

Map<String, dynamic> _$UserVoToJson(UserVo instance) => <String, dynamic>{
      'avatarUrl': instance.avatarUrl,
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'registerDate': instance.registerDate,
      'signature': instance.signature,
    };
