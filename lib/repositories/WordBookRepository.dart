import 'package:word_range_client/config/RepositoryConfig.dart';
import "package:word_range_client/pojo/Result.dart";
import 'package:word_range_client/pojo/queery/WordQuery.dart';
import 'package:word_range_client/repositories/HttpService.dart';

import '../pojo/dto/PageDto.dart';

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

  static Future<Result> getBookInfo(String id) async {
    try{
      Result result = await _httpService.get("apiV1/wordBook/$id");
      return result;
    }catch(e){
      throw Exception("获取词书详情失败：$e");
    }
  }

  static Future<PageDto> getWordListOnBookId(WordQuery wordQuery) async {
    try{
      PageDto result = await _httpService.getPageDto("apiV1/wordBook/allWord", queryParameters: wordQuery.toJson());
      return result;
    }catch(e){
      throw Exception("获取单词列表详情失败：$e");
    }
  }


}