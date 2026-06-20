import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class ApiService {
  static const _url = 'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';

  static Future<List<Article>> fetchArticles() async {
    final res = await http.get(Uri.parse(_url));
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data['results'] as List).map((e) => Article.fromJson(e)).toList();
    }
    throw Exception('Failed to load articles');
  }
}
