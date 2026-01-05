import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:taxiuuse/data/loginmodel.dart';


class loginApiService {
  static const String baseUrl = "http://192.168.1.54:5000/api/login";

  static Future<bool> loginUser(Loginmodel login) async {
    final response = await http.post(
      Uri.parse("$baseUrl"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(login.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }
}
