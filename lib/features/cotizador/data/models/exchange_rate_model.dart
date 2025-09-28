import 'package:app_cambioseguro/features/cotizador/domain/entities/exchange_rate_entity.dart';

class ExchangeRateModel extends ExchangeRateEntity{
  
  const ExchangeRateModel({
    required super.purchasePrice,
    required super.salePrice,
  });

  factory ExchangeRateModel.fromJson(Map<String, dynamic> json) {
    return ExchangeRateModel(
      purchasePrice: (json['purchase_price'] as num).toDouble(),
      salePrice: (json['sale_price'] as num).toDouble(),
    );
  }
}