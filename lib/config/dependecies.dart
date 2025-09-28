import 'package:app_cambioseguro/features/articles/data/datasources/article_datasource.dart';
import 'package:app_cambioseguro/features/articles/data/respositories/article_repository_impl.dart';
import 'package:app_cambioseguro/features/articles/domain/repositories/article_repository.dart';
import 'package:app_cambioseguro/features/articles/domain/usecases/get_articles_usecase.dart';
import 'package:app_cambioseguro/features/articles/presentation/bloc/article_bloc.dart';
import 'package:app_cambioseguro/features/cotizador/data/datasources/exchange_rate_datasource.dart';
import 'package:app_cambioseguro/features/cotizador/data/respositories/exchange_rate_repository_impl.dart';
import 'package:app_cambioseguro/features/cotizador/domain/repositories/exchange_rate_repository.dart';
import 'package:app_cambioseguro/features/cotizador/domain/usecases/convert_currency_usecase.dart';
import 'package:app_cambioseguro/features/cotizador/presentation/bloc/cotizador_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Data Sources
  sl.registerLazySingleton<ExchangeRateDataSource>(
    () => ExchangeRateDataSourceImpl(),
  );

  // Repositories
  sl.registerLazySingleton<ExchangeRateRepository>(
    () => ExchangeRateRepositoryImpl(sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => ConvertCurrencyUsecase(sl()));

  // Bloc
  sl.registerFactory(() => CotizadorBloc(sl())); 

  //ARTICULOS

  // Data Sources
  sl.registerLazySingleton<ArticleDataSource>(
    () => ArticleDataSourceImpl(),
  );

  // Repositories
  sl.registerLazySingleton<ArticleRepository>(
    () => ArticleRepositoryImpl(sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetArticlesUsecase(sl()));

  // Bloc
  sl.registerFactory(() => ArticleBloc(sl()));



}
