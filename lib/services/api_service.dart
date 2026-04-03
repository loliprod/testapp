import 'package:dio/dio.dart';
import '../models/post.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://jsonplaceholder.typicode.com/',
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    },
  ));

  Future<List<Post>> getPosts() async {
    try {
      final response = await _dio.get('posts');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Щось пішло не так на сервері');
      }
    } on DioException catch (e) {
      throw Exception('${e.response?.statusCode} - ${e.message}');
    }
  }
}