import 'package:word_range_client/config/RepositoryConfig.dart';
import "package:word_range_client/pojo/Result.dart";
import 'package:word_range_client/repositories/HttpService.dart';

class WordBookRepository{
  static String get _serverUrl => RepositoryConfig().serverUrl;
  static final HttpService _httpService = HttpService(_serverUrl);

  static Future<Result> getAllBookBaseInfo() async {
    try{
      Result result = await _httpService.get("apiV1/wordBook/allBookInfo");
      return result;
    }catch(e){
      throw Exception("获取词书列表失败：$e");
    }
  }


}