part of 'article_bloc.dart';

@immutable
sealed class ArticleEvent {}

class LoadArticle extends ArticleEvent {
  final int page;
  LoadArticle(this.page);
}

class ResetArticles extends ArticleEvent {}
