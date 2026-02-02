import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class UserListScreen extends StatefulWidget {
    const UserListScreen({super.key});

    @override
    State<UserListScreen> createState()=> _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen>{
    List<User> users=[];
    bool isLoading=false;
    String lastFetched="Never";

    @override
    void initState(){
        super.initState();
        loadLastFetchedTime();
        fetchUsers();
    }

    Future<void> loadLastFetchedTime() async{
        final prefs=await SharedPreferences.getInstance();
        setState((){
            lastFetched=prefs.getString('lastFetched')??"Never";
        });
    }

    Future<void> fetchUsers() async{
        setState(()=> isLoading=true);

        final response= await http.get(
            Uri.parse('https://jsonplaceholder.typicode.com/users'),
        );

        if(response.statusCode==200){
            final List data=json.decode(response.body);
            users= data.map((e)=>User.fromJson(e)).toList();

            final prefs=await SharedPreferences.getInstance();
            final now=DateTime.now().toString();
            await prefs.setString('lastFetched',now);

            setState((){
                lastFetched=now;
                isLoading=false;
            });

        }else{
            setState(()=> isLoading=false);
            throw Exception('Failed to load users');
        }
    }

    @override
    Widget build(BuildContext context){
        return Scaffold(
            appBar:AppBar(
                title:const Text("User Explorer"),
            ),
            body: Column(
                children:[
                    Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                            "Last fetched: $lastFetched",
                            style:const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                    ),
                    Expanded(
                        child: RefreshIndicator(
                            onRefresh: fetchUsers,
                            child: isLoading
                            ? const Center(child:CircularProgressIndicator())
                            : ListView.builder(
                                itemCount: users.length,
                                itemBuilder: (context, index){
                                    final user= users[index];
                                    return ListTile(
                                        leading: CircleAvatar(
                                            child: Text(user.name[0]),
                                        ),
                                        title: Text(user.name),
                                        subtitle: Text(user.email),
                                    );
                                },
                            ),
                        ),
                    ),
                ],
            ),
        );
    }
}