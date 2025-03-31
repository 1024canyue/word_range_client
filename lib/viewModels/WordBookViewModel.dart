

import 'package:word_range_client/pojo/Result.dart';
import 'package:word_range_client/repositories/WordBookRepository.dart';

class WordBookViewModel{

  Future<Result> getAllBookBaseInfo() async {
    Result result = await WordBookRepository.getAllBookBaseInfo();
    return result;
  }

  Future<Result> getBookInfo(String id) async {
    Result result = await WordBookRepository.getBookInfo(id);
    return result;
  }

}