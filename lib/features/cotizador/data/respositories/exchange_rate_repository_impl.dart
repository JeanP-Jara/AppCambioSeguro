import 'package:app_cambioseguro/features/cotizador/data/datasources/exchange_rate_datasource.dart';
import 'package:app_cambioseguro/features/cotizador/domain/entities/exchange_rate_entity.dart';
import 'package:app_cambioseguro/features/cotizador/domain/repositories/exchange_rate_repository.dart';

class ExchangeRateRepositoryImpl implements ExchangeRateRepository{
  final ExchangeRateDataSource remoteDataSource;

  ExchangeRateRepositoryImpl(this.remoteDataSource);

  @override
  Stream<ExchangeRateEntity> getExchangeRate(){
    return remoteDataSource.getExchangeRate();
  }
}