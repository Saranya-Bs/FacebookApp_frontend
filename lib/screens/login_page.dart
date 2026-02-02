import 'package:facebook_app_ui/screens/feed_page.dart';
import 'package:facebook_app_ui/screens/home_page.dart';
import 'package:facebook_app_ui/services/auth_service.dart';
import 'package:flutter/material.dart';

import '../services/token_storage.dart';

class LoginPage extends StatefulWidget{
    const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>{

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController= TextEditingController();

  bool isLoading=false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("LogIn"),
        centerTitle: true,
      ),
      body:  Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             TextField(
              controller: emailController,
              decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder()
              ),
            ),

            const SizedBox(height: 16,),

             TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder()
              ),
            ),

            const SizedBox(height: 24,),

            SizedBox(width: double.infinity,child:ElevatedButton(onPressed: () async{
              final email=emailController.text.trim();
              final password=passwordController.text.trim();

              if(email.isEmpty || password.isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please enter valid email and password")),
                );

                return;
              }

              setState(() {
                isLoading=true;
              });

              try{
                final token=await AuthService.login(email: email, password: password);
                debugPrint("Inside try block");

                final token1 = await TokenStorage.getToken();
                debugPrint("Stored Token: $token1");

                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login Successful!")));
                // debugPrint(token);
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>const FeedPage()));
              }catch(e){
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Invalid Credentials! Login Failed!")));
              }finally{
                setState(() {
                  isLoading=false;
                });
              }

              debugPrint("Ready to LogIn");
              debugPrint("Password: $password");
            }, child: const Text("Login")),),



          ],
        ),
      ),
    );

  }
  
}

