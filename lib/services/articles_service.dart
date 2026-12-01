import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class ArticlesService {
  static Dio dio = Dio();
<<<<<<< HEAD
  static Future<Articles> fetchData({required String category}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=28ebf3181c76493d8367e212f26fed6d",
      );
      return Articles.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("Other error: ${other.toString()}");
    }
  }

  static Future<Articles> SearchData({required String title}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/everything?q=$title&from=2026-11-01&sortBy=publishedAt&apiKey=28ebf3181c76493d8367e212f26fed6d",
=======
  static Future<Articles> fetchData({required String cat}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$cat&apiKey=a410b1724f84452c8df8a810efe34642",
>>>>>>> becaa541597b51ec9f721fe6a3f30c10ac52ef4b
      );
      return Articles.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("Other error: ${other.toString()}");
    }
  }
}
