import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  Future<List<Post>> fetchPosts() async {
    final response = await http.get(
      Uri.parse('https://69e037b129c070e6597b3d56.mockapi.io/news/tintuc'),
    );

    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception('Lỗi tải dữ liệu');
    }
  }
}