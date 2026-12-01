import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/search_screen.dart';
import 'package:news_app/widgets/news_item.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
<<<<<<< HEAD
  const HomeScreen({super.key, required this.Cateory});
  final String Cateory;
=======
  final String category;
  const HomeScreen({required this.category, super.key});
>>>>>>> becaa541597b51ec9f721fe6a3f30c10ac52ef4b

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily News",style: TextStyle(fontWeight: .bold, fontSize: 35),
),
        backgroundColor: const Color.fromARGB(255, 223, 126, 145),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Consumer<ArticleProvider>(
        builder: (context, value, child) {
          final data = value.dataModel?.articles;
          if (data == null) {
<<<<<<< HEAD
            value.getNews(category: Cateory);
=======
            value.getNews(category: category);
>>>>>>> becaa541597b51ec9f721fe6a3f30c10ac52ef4b
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
              itemCount: data.length,
              itemBuilder: (context, index) => NewsItem(article: data[index]),
            );
          }
        },
      ),
    );
  }
}
