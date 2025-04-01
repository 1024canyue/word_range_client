

import 'package:word_range_client/pojo/Result.dart';
import 'package:word_range_client/pojo/queery/WordQuery.dart';
import 'package:word_range_client/repositories/WordBookRepository.dart';

import '../pojo/dto/PageDto.dart';

class WordBookViewModel{

  Future<Result> getAllBookBaseInfo() async {
    Result result = await WordBookRepository.getAllBookBaseInfo();
    return result;
  }

  Future<Result> getBookInfo(String id) async {
    Result result = await WordBookRepository.getBookInfo(id);
    return result;
  }

  Future<PageDto> getWordListOnBookId(WordQuery wordQuery) async {
    return await WordBookRepository.getWordListOnBookId(wordQuery);
  }

}