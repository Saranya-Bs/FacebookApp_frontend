import 'dart:convert';

import 'package:facebook_app_ui/models/post.dart';
import 'package:facebook_app_ui/services/post_service.dart';
import 'package:facebook_app_ui/services/token_storage.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../widgets/post_card.dart';

class FeedPage extends StatelessWidget{
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Feed")),
      body: FutureBuilder<List<Post>>(
        future: PostService.getFeed(),
        builder: (context,snapshot){
          if(snapshot.connectionState==ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator(),);
          }

          if(snapshot.hasError){
            return Center(child: Text("Error: ${snapshot.error} "),);
          }

          if(!snapshot.hasData || snapshot.data!.isEmpty){
            return const Center(child: Text("No Posts are made yet"),);
          }

          final posts=snapshot.data!;

          return ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context,index) {
                return PostCard(post: posts[index]);
              },

              );
        },
      ),
    );
  }

 }