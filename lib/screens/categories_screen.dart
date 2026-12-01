import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter/widgets.dart';
import 'package:news_app/widgets/custom_category.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});
=======
import 'package:news_app/widgets/category_widget.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});
>>>>>>> becaa541597b51ec9f721fe6a3f30c10ac52ef4b

  @override
  Widget build(BuildContext context) {
    return Scaffold(
<<<<<<< HEAD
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
=======
      appBar: AppBar(title: const Text("Categories")),
      body: Padding(
        padding: const EdgeInsets.all(16),
>>>>>>> becaa541597b51ec9f721fe6a3f30c10ac52ef4b
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              children: [
                Expanded(
<<<<<<< HEAD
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
=======
                  child: CategoryWidget(
                    text: "Sports",
                    color: const Color(0xff123B63),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CategoryWidget(
                    text: "Politics",
                    color: const Color(0xff3f6689),
>>>>>>> becaa541597b51ec9f721fe6a3f30c10ac52ef4b
                  ),
                ),
              ],
            ),
<<<<<<< HEAD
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
=======
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CategoryWidget(
                    text: "Science",
                    color: const Color(0xff567d72),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CategoryWidget(
                    text: "Business",
                    color: const Color(0xff8b704e),
>>>>>>> becaa541597b51ec9f721fe6a3f30c10ac52ef4b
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
