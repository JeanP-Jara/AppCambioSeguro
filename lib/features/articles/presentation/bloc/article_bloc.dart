import 'package:app_cambioseguro/features/articles/domain/entities/article_entity.dart';
import 'package:app_cambioseguro/features/articles/domain/usecases/get_articles_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'article_event.dart';
part 'article_state.dart';

class ArticleBloc extends Bloc<ArticleEvent, ArticleState> {
  final GetArticlesUsecase getArticlesUsecase;

  ArticleBloc(this.getArticlesUsecase) : super(ArticleInitial()) {
    on<LoadArticle>(_onLoadArticle);
    on<ResetArticles>((event, emit) {
      emit(ArticleInitial());
    });
  }

  Future<void> _onLoadArticle(LoadArticle event, Emitter<ArticleState> emit) async {    
    try {      
      if (state is ArticleInitial) {
        final data = await getArticlesUsecase(event.page);
        emit(ArticleLoaded(
          articleEntity: data,
          currentPage: event.page,
          hasMore: data.pageSelected < data.pages,
        ));
      } else if (state is ArticleLoaded) {
        final currentState = state as ArticleLoaded;
        if (!currentState.hasMore) return;

        final data = await getArticlesUsecase(event.page);
        emit(currentState.copyWith(
          articleEntity: currentState.articleEntity.copyWith(
            data: event.page == 1 ? data.data : [...currentState.articleEntity.data, ...data.data],
            pageSelected: data.pageSelected,
            pages: data.pages,
          ),
          currentPage: event.page,
          hasMore: data.pageSelected < data.pages,
        ));
      }
    } catch (e) {
      emit(ArticleError(e.toString()));
    }
  }
}
