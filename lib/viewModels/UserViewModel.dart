import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:word_range_client/pojo/vo/LoginResponseVo.dart';
import 'package:word_range_client/pojo/vo/UserVo.dart';
import 'package:word_range_client/repositories/UserRepository.dart';

import '../pojo/Result.dart';


class UserViewModel {
  UserViewModel() {
    initializeCurrentUser();
  }
  UserVo? _currentUser;

  UserVo? get currentUser => _currentUser;

  Future<void> initializeCurrentUser() async {
    _currentUser = await _fetchCurrentUserFromLocalStorage();
  }

  Future<UserVo?> _fetchCurrentUserFromLocalStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString("currentUser");
    if (userJson != null) {
      return UserVo.fromJson(json.decode(userJson));
    }
    return null;
  }

  Future<UserVo?> saveCurrentUserToLocalStorage(String userVoJson) async {
    final prefs = await SharedPreferences.getInstance();
    if (userVoJson != '') {
      prefs.setString("currentUser", userVoJson);
    }
    return null;
  }

  Future<Result> login(String phone, String password) async{
    Result result = await UserRepository.login(phone, password);
    LoginResponseVo loginResponseVo = LoginResponseVo.fromJson(result.data ?? {});
    return result;
  }


}
