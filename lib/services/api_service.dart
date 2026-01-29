import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class ApiService {
  final String baseUrl = "https://697a30e2cc9c576a8e1917d5.mockapi.io/appgamesnews";

  Future<List<News>> fetchNews() async {
    final response = await http.get(Uri.parse(baseUrl));

    final List data = json.decode(response.body);
    return data.map((e) => News.fromJson(e)).toList();
  }
}
