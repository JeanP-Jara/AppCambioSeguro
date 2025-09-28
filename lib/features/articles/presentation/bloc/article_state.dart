part of 'article_bloc.dart';

@immutable
sealed class ArticleState {}

final class ArticleInitial extends ArticleState {}

class ArticleLoading extends ArticleState {}

final class ArticleLoaded extends ArticleState {
  final ArticleEntity articleEntity;
  final int currentPage;
  final bool hasMore;
  
  ArticleLoaded({ 
    required this.articleEntity,
    required this.currentPage,
    required this.hasMore,
  });

  ArticleLoaded copyWith({
    ArticleEntity ? articleEntity,
    int ? currentPage,
    bool ? hasMore,
  }){
    return ArticleLoaded(
      articleEntity: articleEntity ?? this.articleEntity,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class ArticleError extends ArticleState {
  final String message;

  ArticleError(this.message);
}
