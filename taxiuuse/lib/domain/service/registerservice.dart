import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:taxiuuse/data/registermodel.dart';

class ApiService {
  static const String baseUrl = "http://192.168.1.54:5000/api/register";

  static Future<bool> registerUser(UserModel user) async {
    final response = await http.post(
      Uri.parse("$baseUrl"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }
}
