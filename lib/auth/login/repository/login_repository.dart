import 'dart:convert';

import 'package:auth_demo/auth/login/models/login_req_model.dart';
import 'package:http/http.dart' as http;

class LoginRepository {
  Future<http.Response> login({required LoginReqModel loginReqModel}) async {
    try {
      var data = jsonEncode(loginReqModel);
      http.Response response = await http.post(
        Uri.parse("https://dummyjson.com/auth/login"),
        body: data,
        headers: {"Content-Type": "application/json"},
      );
      return response;
    } catch (e) {
      throw Exception(e);
    }
  }
}
