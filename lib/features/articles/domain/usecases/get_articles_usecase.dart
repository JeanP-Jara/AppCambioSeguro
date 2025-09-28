import 'package:app_cambioseguro/features/articles/domain/entities/article_entity.dart';
import 'package:app_cambioseguro/features/articles/domain/repositories/article_repository.dart';

class GetArticlesUsecase {
  final ArticleRepository repository;

  GetArticlesUsecase(this.repository);

  Future<ArticleEntity> call(int page) async {
    return await repository.getArticles(page);
  }
}