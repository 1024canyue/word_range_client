import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:word_range_client/pojo/Result.dart';

class HttpService {
  final String _baseUrl;

  HttpService(this._baseUrl);

  // Future<void> refreshJwt() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   var phone = prefs.getString("phone");
  //   var password = prefs.getString("password");
  //   if(phone == null || password == null){
  //     return;
  //   }
  //   UserRepository.login(phone, password);
  // }

  Future<Result> post(String path, Map<String, dynamic> body, {Map<String, String>? headers}) async {
    var url = Uri.parse('$_baseUrl/$path');
    var jsonBody = jsonEncode(body);
    final prefs = await SharedPreferences.getInstance();
    final defaultHeaders = headers ?? {'Content-Type': 'application/json'};
    var token = prefs.getString("token");
    if(token != null){
      defaultHeaders.addAll({"JWT":token});
    }

    print("URL:$url;body:$jsonBody;header:$defaultHeaders");

    final response = await http.post(url, body: jsonBody, headers: defaultHeaders);

    if (response.statusCode == 200) {
      Utf8Decoder decoder = new Utf8Decoder();
      return Result.fromJson(jsonDecode(decoder.convert(response.bodyBytes)));
    } else {
      throw Exception('网路错误:${response.statusCode}');
    }
  }

  Future<Result> get(String path, {Map<String, dynamic>? queryParameters, Map<String, String>? headers}) async {
    Uri url;
    final prefs = await SharedPreferences.getInstance();

    if(queryParameters == null){
      url = Uri.parse('$_baseUrl/$path');
    }else{
      url = Uri.parse('$_baseUrl/$path').replace(queryParameters: queryParameters);
    }
    final defaultHeaders = headers ?? {};

    var token = prefs.getString("token");
    if(token != null){
      defaultHeaders.addAll({"JWT":token});
    }

    print("URL:$url;header:$defaultHeaders");

    final response = await http.get(url, headers: defaultHeaders);

    if (response.statusCode == 200) {
      Utf8Decoder decoder = Utf8Decoder();
      return Result.fromJson(jsonDecode(decoder.convert(response.bodyBytes)));
    } else {
      throw Exception('网络错误:${response.statusCode}');
    }
  }

}