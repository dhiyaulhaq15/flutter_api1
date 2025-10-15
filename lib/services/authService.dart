import 'dart:convert';

import 'package:http/http.dart' as http;

class Authservice {
  final String baseUrl = 'https://68eb1b1376b3362414ccd959.mockapi.io/api/v1/logins';
  Future<Map<String, dynamic>?> login(String email, String password) async{
    final url = Uri.parse('$baseUrl?email=$email&password=$password');
    final response = await http.get(url);
    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      if(data.isNotEmpty){
        return data.first;
      }else{
        return null;
      }
    }else{
      throw Exception('Gagal memuat server');
    }
  }
}