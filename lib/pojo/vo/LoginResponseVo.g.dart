// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'LoginResponseVo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseVo _$LoginResponseVoFromJson(Map<String, dynamic> json) =>
    LoginResponseVo(
      permissions: (json['permissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      token: json['token'] as String?,
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$LoginResponseVoToJson(LoginResponseVo instance) =>
    <String, dynamic>{
      'permissions': instance.permissions,
      'token': instance.token,
      'userId': instance.userId,
    };
