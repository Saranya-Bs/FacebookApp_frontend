import 'dart:convert';

import 'package:facebook_app_ui/models/post.dart';
import 'package:facebook_app_ui/services/token_storage.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class PostService{
  static const String baseUrl="http://localhost:8080";

  static Future<List<Post>> getFeed() async{
    final token=await TokenStorage.getToken();

    if(token==null){
      throw Exception("Token Not Found");
    }

    final response=await http.get(Uri.parse("$baseUrl/api/post/allposts"),
    headers: {
      "Authorization":"Bearer $token",
      "Content-Type":"application/json"
    });

    if(response.statusCode==200){
      final List data= jsonDecode(response.body);
      return data.map((e)=> Post.fromJson(e)).toList();
    }else{
      throw Exception("Failed to fetch posts");
    }

  }

  static Future<void> createPost({required String caption,required List<XFile> images}) async{

    final token=await TokenStorage.getToken();

    if(token==null){
      throw Exception("Token Not Found");
    }

    final request= http.MultipartRequest(
      "POST",
      Uri.parse("$baseUrl/posts")
    );
    request.headers['Authorization']="Bearer $token";
    request.fields['post']= caption;

    for(var image in images){
      request.files.add(
        await http.MultipartFile.fromPath('images', image.path),
      );
    }

    final response=await request.send();

    if(response.statusCode!=200 || response.statusCode!=201){
      throw Exception("Failed to Create Post");
    }
  }
  
}