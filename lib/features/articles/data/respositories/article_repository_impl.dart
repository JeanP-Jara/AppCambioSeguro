import 'package:app_cambioseguro/features/articles/data/datasources/article_datasource.dart';
import 'package:app_cambioseguro/features/articles/domain/entities/article_entity.dart';
import 'package:app_cambioseguro/features/articles/domain/repositories/article_repository.dart';

class ArticleRepositoryImpl extends ArticleRepository{
  final ArticleDataSource remoteDataSource;

  ArticleRepositoryImpl(this.remoteDataSource);

  @override
  Future<ArticleEntity> getArticles(int page) async {
    return await remoteDataSource.getArticles(page);
  }
}