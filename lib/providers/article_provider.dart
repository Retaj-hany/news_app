import 'package:flutter/foundation.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/articles_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? dataModel;
  Articles? searchModel;

<<<<<<< HEAD

  Future<void> getNews({required String category}) async {
    dataModel = await ArticlesService.fetchData(category: category);
=======
  Future<void> getNews({required String category}) async {
    dataModel = await ArticlesService.fetchData(cat: category);
>>>>>>> becaa541597b51ec9f721fe6a3f30c10ac52ef4b
    notifyListeners();
  }

   Future<void> SearchNews({required String title}) async {
    searchModel = await ArticlesService.SearchData(title: title);
    notifyListeners();
  }


}
