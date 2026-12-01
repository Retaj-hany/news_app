import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app/widgets/custom_category.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Categories",
          style: TextStyle(fontWeight: .bold, fontSize: 35),
        ),
        backgroundColor: const Color.fromARGB(255, 223, 126, 145),
      ),
      body: Padding(
        padding: .all(16),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomCategory(
                    color: const Color.fromARGB(255, 217, 128, 157),
                    text: "sports",
                  ),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: CustomCategory(
                    color: const Color.fromARGB(255, 230, 103, 145),
                    text: "politics",
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: CustomCategory(
                    color: const Color.fromARGB(255, 242, 134, 236),
                    text: "science",
                  ),
                ),
                const SizedBox(width: 16),

                Expanded(
                  child: CustomCategory(
                    color: const Color.fromARGB(255, 215, 122, 234),
                    text: "business",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
