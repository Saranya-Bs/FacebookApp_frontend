import 'dart:convert';
import 'package:http/http.dart' as http;
import 'token_storage.dart';

class AuthService {
  static const String baseUrl = "http://localhost:8080";

  static Future<String> login({
    required String email,
    required String password,
  }) async {
    print("In AuthService");

    final response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data["token"];

      await TokenStorage.saveToken(token);
      return token;
    } else {
      throw Exception("Invalid Credentials");
    }
  }
}
