import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';
import '../models/news_model.dart';

final newsProvider = FutureProvider<List<News>>((ref) {
  return ApiService().fetchNews();
});
