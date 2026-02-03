import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/users_model.dart';

class UsersService {
  Future<List<UsersModel>> getUsers() async {
    final response = await http.get(
      Uri.parse("https://api.escuelajs.co/api/v1/users"),
    );

    try {
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((e) => UsersModel.fromJson(e)).toList();
      } else {
        // Handle jika status code bukan 200 (misal 404 atau 500)
        throw Exception("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      // Menangkap error dari json.decode atau error lainnya
      throw Exception("Gagal memproses data: $e");
    }
    // Tidak butuh return di sini lagi karena semua jalur sudah ada throw atau return
  }
}
