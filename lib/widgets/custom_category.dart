import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/home_screen.dart';
import 'package:provider/provider.dart';

class CustomCategory extends StatelessWidget {
  CustomCategory({super.key, required this.color, required this.text});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final objectprovider = context.read<ArticleProvider>();
    return InkWell(
      onTap: () {
        objectprovider.dataModel = null;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen(Cateory: text)),
        );
      },
      borderRadius: .circular(20),
      child: Card(
        elevation: 20,
        child: Container(
          width: 300,
          height: 100,
          alignment: .center,
          padding: .all(25),
          decoration: BoxDecoration(color: color, borderRadius: .circular(10)),
          child: Text(
            text,
            style: TextStyle(
              fontWeight: .bold,
              fontSize: 25,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
