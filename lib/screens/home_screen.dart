import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';


class HomeScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final newsAsync = ref.watch(newsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Game News")),
      body: newsAsync.when(
        data: (news) => ListView.builder(
          itemCount: news.length,
          itemBuilder: (context, index) {
            return Card(
              child: InkWell(
                 onTap: () {
                 Navigator.push(
               context,
                 MaterialPageRoute(
               builder: (_) => DetailScreen(news: news[index]),
                ),
              );
             },
              child: ListTile(
                leading: Image.network(
                 news[index].imageUrl,
                 width: 60,
                 height: 60,
               fit: BoxFit.cover,
               errorBuilder: (_, __, ___) =>
            const Icon(Icons.image_not_supported),
      ),
            title: Text(news[index].title),
            subtitle: Text(news[index].description),
    ),
  ),
);

          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }
}

