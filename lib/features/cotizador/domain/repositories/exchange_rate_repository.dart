import 'package:app_cambioseguro/features/cotizador/domain/entities/exchange_rate_entity.dart';

abstract class ExchangeRateRepository {
  Stream<ExchangeRateEntity> getExchangeRate();
}