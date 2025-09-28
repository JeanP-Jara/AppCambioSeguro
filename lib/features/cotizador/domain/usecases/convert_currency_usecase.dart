import 'package:app_cambioseguro/features/cotizador/domain/entities/exchange_rate_entity.dart';
import 'package:app_cambioseguro/features/cotizador/domain/repositories/exchange_rate_repository.dart';

class ConvertCurrencyUsecase {
  final ExchangeRateRepository repository;

  ConvertCurrencyUsecase(this.repository);

  Stream<ExchangeRateEntity> call() {
    return repository.getExchangeRate();
    //return ;
  }
  
  double solesToDollars(double soles, double salePrice) {
    return soles / salePrice;
  }

  double dollarsToSoles(double dollars, double purchasePrice) {
    return dollars * purchasePrice;
  }
}