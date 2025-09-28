part of 'cotizador_bloc.dart';

@immutable
sealed class CotizadorEvent {}

class LoadExchangeRate extends CotizadorEvent {}

class AmountChanged extends CotizadorEvent {
  final double amount;
  AmountChanged(this.amount);
}
