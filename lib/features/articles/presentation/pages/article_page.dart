import 'package:app_cambioseguro/config/dependecies.dart';
import 'package:app_cambioseguro/core/constants/colors.dart';
import 'package:app_cambioseguro/features/articles/presentation/bloc/article_bloc.dart';
import 'package:app_cambioseguro/features/articles/presentation/widgets/article_placeholder_widget.dart';
import 'package:app_cambioseguro/features/articles/presentation/widgets/banner_widget.dart';
import 'package:app_cambioseguro/features/articles/presentation/widgets/data_article_widget.dart';
import 'package:app_cambioseguro/features/articles/presentation/widgets/error_widget.dart';
import 'package:app_cambioseguro/shared/presentation/widgets/drawer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArticleView extends StatelessWidget {
  const ArticleView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ArticleBloc>(),
      child: ArticlePage(),
    );
  }
}

class ArticlePage extends StatefulWidget {
  const ArticlePage({super.key});

  @override
  State<ArticlePage> createState() => _ArticlePageState();
}

class _ArticlePageState extends State<ArticlePage> {
  late ScrollController _scrollController;

  @override
  void initState() {
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    context.read<ArticleBloc>().add(LoadArticle(1));
    super.initState();
  }

  void _scrollListener() {    
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 && !_scrollController.position.outOfRange) {
      final state = context.read<ArticleBloc>().state;
      if (state is ArticleLoaded && state.hasMore) {
        context.read<ArticleBloc>().add(
          LoadArticle(state.currentPage + 1),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("cambio seguro", style: TextStyle(color: Colors.white)),
        backgroundColor: Kcolors.kPrimaryColors,
        foregroundColor: Colors.white,
      ),
      drawer: DrawerWidget(),
      body: BlocBuilder<ArticleBloc, ArticleState>(
        builder: (context, state) {
          if (state is ArticleLoading) {
            return ArticlePlaceholderWidget();
          } else if (state is ArticleError) {
            return ErrorView(
              onPressed: () {
                context.read<ArticleBloc>().add(ResetArticles());
                context.read<ArticleBloc>().add(LoadArticle(1));
              },
            );
          } else if (state is ArticleLoaded) {
            final article = state.articleEntity;
            return CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(child: BannerWidget(article: article)),
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final data = state.articleEntity.data[index];
                    //print("object $index");
                    return DataArticleWidget(data: data);
                  }, childCount: state.articleEntity.data.length),
                ),
              ],
            );
          }
          return ArticlePlaceholderWidget();
        },
      ),
    );
  }
}

