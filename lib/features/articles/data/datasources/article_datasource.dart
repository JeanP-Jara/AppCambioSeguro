import 'dart:convert';

import 'package:app_cambioseguro/core/network/http_service.dart';
import 'package:app_cambioseguro/features/articles/data/models/article_model.dart';

abstract class ArticleDataSource {
  Future<ArticleModel> getArticles(int page);
}

class ArticleDataSourceImpl implements ArticleDataSource {
  final HttpService client = HttpService(enableLogging: true);

  ArticleDataSourceImpl();

  @override
  Future<ArticleModel> getArticles(int page) async {
    final response = await client.get(
      'https://api.cambioseguro.com/api/v1.1/config/articles?page=$page',
    );

    if (response.statusCode == 200) {
      final dynamic data = jsonDecode(response.body);
      return ArticleModel.fromMap(data);
    } else {
      throw Exception("Error al obtener artículos");
    }
  }
}