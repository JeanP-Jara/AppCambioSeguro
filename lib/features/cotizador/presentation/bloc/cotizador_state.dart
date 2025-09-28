part of 'cotizador_bloc.dart';

@immutable
sealed class CotizadorState {}

final class CotizadorInitial extends CotizadorState {}

class CotizadorLoading extends CotizadorState {}

class CotizadorLoaded extends CotizadorState {
  final ExchangeRateEntity exchangeRate;
  final double amount;
  final double resultBuy;
  final double resultSell;

  CotizadorLoaded({
    required this.exchangeRate,
    required this.amount,
    required this.resultBuy,
    required this.resultSell,
  });

  CotizadorLoaded copyWith({
    ExchangeRateEntity? exchangeRate,
    double? amount,
    double? resultBuy,
    double? resultSell,
  }) {
    return CotizadorLoaded(
      exchangeRate: exchangeRate ?? this.exchangeRate,
      amount: amount ?? this.amount,
      resultBuy: resultBuy ?? this.resultBuy,
      resultSell: resultSell ?? this.resultSell,
    );
  }
}

class CotizadorError extends CotizadorState {
  final String message;

  CotizadorError(this.message);
}