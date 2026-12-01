import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/news_item.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final objectprovider = context.read<ArticleProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Search News",
          style: TextStyle(fontWeight: .bold, fontSize: 35),
        ),
        backgroundColor: const Color.fromARGB(255, 223, 126, 145),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              onChanged: (value) {
                objectprovider.SearchNews(title: value);
              },
              decoration: InputDecoration(
                hintText: "Enter a title to search",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 16),
            Consumer<ArticleProvider>(
              builder: (context, value, child) {
                final searchData = value.searchModel?.articles;
                if (searchData == null || searchData.isEmpty) {
                  return Text("No search results");
                } else {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: searchData.length,
                      itemBuilder: (context, index) =>
                          NewsItem(article: searchData[index]),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
