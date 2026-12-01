import 'package:flutter/foundation.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/articles_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? dataModel;
  Articles? searchModel;


  Future<void> getNews({required String category}) async {
    dataModel = await ArticlesService.fetchData(category: category);
    notifyListeners();
  }

   Future<void> SearchNews({required String title}) async {
    searchModel = await ArticlesService.SearchData(title: title);
    notifyListeners();
  }


}
