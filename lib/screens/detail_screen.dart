import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../models/news_model.dart'; // atau news_model.dart


class DetailScreen extends StatelessWidget {
  final News news;

  const DetailScreen({super.key, required this.news});

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text(news.title),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            news.imageUrl,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.image_not_supported, size: 100),
          ),
          const SizedBox(height: 16),
          Text(
            news.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(news.description),
        ],
      ),
    ),
  );
}
}