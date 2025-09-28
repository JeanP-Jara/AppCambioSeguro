import 'package:app_cambioseguro/features/articles/domain/entities/article_entity.dart';

abstract class ArticleRepository {
  Future<ArticleEntity> getArticles(int page);

}