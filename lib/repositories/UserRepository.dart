import 'package:word_range_client/config/RepositoryConfig.dart';
import "package:word_range_client/pojo/Result.dart";
import 'package:word_range_client/repositories/HttpService.dart';

import '../pojo/dto/LoginDto.dart';

class UserRepository{
  static String get _serverUrl => RepositoryConfig().serverUrl;
  static final HttpService _httpService = HttpService(_serverUrl);

  static Future<Result> login(String phone, String password) async {
    var loginDtoJson = LoginDto(phone: phone, password: password).toJson();
    try{
      // 这里await等待异步完成
      Result result = await _httpService.post('apiV1/user/login', loginDtoJson);
      return result;
    }catch(e){
      throw Exception('登录失败: $e');
    }
  }


}