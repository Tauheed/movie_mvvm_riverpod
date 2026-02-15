
import 'dart:convert';
import 'dart:math';

import '../../constants/api_constants.dart';
import 'package:http/http.dart' as http;

class APIService {

  static final APIService _singleton = APIService._internal();

  factory APIService() {
    return _singleton;
  }

  APIService._internal();


  Future<dynamic> getRequest(String urlString) async {
    // Create URL
      Uri url = Uri.parse(ApiConstants.baseUrl + '$urlString');
    // http request
      final response = await http.get(url, headers: ApiConstants.headers);

    // Handle response
      if (response.statusCode == 200) {
        dynamic responseJson = json.decode(response.body.toString());
        return responseJson;
      } else {
        throw Exception("Bad Request");
      }
  }

  // Manage POST request, handle query request, ...
  Future<dynamic> postRequest() async{
    return "";
  }

}