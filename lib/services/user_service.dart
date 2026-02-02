import 'dart:convert';
import 'dart:io';

import 'package:facebook_app_ui/services/token_storage.dart';
import 'package:http/http.dart' as http;

class UserService{
  static const String baseUrl="http://localhost:8080";

  static Future<List<dynamic>> getProfile() async{
    final token=await TokenStorage.getToken();

    if(token==null){
      throw Exception("No token found");
    }

    final response=await http.get(
        Uri.parse("$baseUrl/api/users"),
      headers: {
          "Authorization": "Bearer $token",
          "Content-Type":"application/json"
      }
    );

    if(response.statusCode==200){
      return jsonDecode(response.body);
    }else{
      throw Exception("Failed to fetch user !!");
    }
  }
}