import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  final String apiKey = "cab0bd3774074948872174e096522b1f"; 

  Future<List<Article>> fetchTopHeadlines({String category = "general"}) async {
  final url =
      "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=$apiKey";
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    List articles = data['articles'];
    return articles.map((json) => Article.fromJson(json)).toList();
  } else {
    throw Exception("Xatolik: ${response.reasonPhrase}");
  }
}

Future<List<Article>> searchNews(String query) async {
  final url =
      "https://newsapi.org/v2/everything?q=$query&apiKey=$apiKey";
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    List articles = data['articles'];
    return articles.map((json) => Article.fromJson(json)).toList();
  } else {
    throw Exception("Xatolik: ${response.reasonPhrase}");
  }
}


//   Future<List<Article>> fetchTopHeadlines() async {
//     final url =
//         "https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey";
//     final response = await http.get(Uri.parse(url));

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       List articles = data['articles'];
//       return articles.map((json) => Article.fromJson(json)).toList();
//     } else {
//       throw Exception("Xatolik: ${response.reasonPhrase}");
//     }
//   }
}
