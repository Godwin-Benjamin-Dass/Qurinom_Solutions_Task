import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthRepository {
  final String baseUrl = "http://45.129.87.38:6065";

  Future<UserModel> login(String email, String password, String role) async {
    final url = Uri.parse("$baseUrl/user/login");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
        "role": role,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      SharedPreferences pref = await SharedPreferences.getInstance();
      pref.setString(
          'userData',
          jsonEncode({
            'token': data['data']['token'],
            'user': data['data']['user'],
          }));
      return UserModel.fromJson(data['data']['user']);
    } else {
      throw Exception("Login failed: ${response.body}");
    }
  }
}
