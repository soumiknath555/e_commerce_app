import 'dart:convert';
import 'dart:io';

import 'package:ecomarce_app/data/constant/app_constant.dart';
import 'package:ecomarce_app/data/helper/app_exception.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiHelper {
  ///get
  void getApi({required String url}) async {
      try{
        http.Response response = await http.get(Uri.parse(url));
      } on SocketException catch (e){
        NoInternetException(desc: e.message);
      }
  }

  ///post
  dynamic postApi({
    required String url,
    Map<String, dynamic>? bodyParams,
    bool isAuth = false,
    Map<String ,String>? headers,
  }) async {
    if(!isAuth) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString(AppConstant.KEY_USER_TOKEN) ?? "";
      headers ??= {};
      headers["Authorization"] = "Bearer $token";
    }


    try {
      http.Response response = await http.post(
        Uri.parse(url),
        body: bodyParams != null ? jsonEncode(bodyParams) : null,
        headers: headers,
      );
      return returnResponce(response);
    } on SocketException catch (e) {
      throw NoInternetException(desc: e.message);
    } catch (e) {
      throw ServerException(desc: "Something Went Wrong");
    }
  }

  dynamic returnResponce(http.Response res) {
    switch (res.statusCode) {
      case 200:
        {
          /// Success
          return jsonDecode(res.body);
        }

      case 300:
        {
          return FetchDataException(desc: res.body);
        }

      case 400:
        {
          return BadRequestException(desc: res.body);
        }

      case 500:
        {
          return ServerException(desc: res.body);
        }
    }
  }
}
