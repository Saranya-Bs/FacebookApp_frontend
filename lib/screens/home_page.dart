
import 'package:facebook_app_ui/services/user_service.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
            title: const Text("Home Page"),
          centerTitle: true,
        ),
        body: FutureBuilder<List<dynamic>>(
          future: UserService.getProfile(),
          builder: (context,snapshot){
            if(snapshot.connectionState==ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator());
            }

            if(snapshot.hasError){
              // print("${snapshot.error}");
              return Center(child: Text("Error: ${snapshot.error}"));
            }

          print("{${snapshot.data} \n \n this is the data present in the snapshot");
            final data=snapshot.data;
            
            return Padding(padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Id of the User: ${data![1]['id']}"),
                  Text("FirstName: ${data[1]['firstName']}"),
                  Text("LastName: ${data[1]['lastName']}"),
                  Text("Name: ${data[1]['email']}"),
                  Text("Profile: ${data[1]['profile']}")
                ],

              ),
            );
          }
        ),
      );
  }

}