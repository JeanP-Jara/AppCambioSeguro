import 'package:app_cambioseguro/features/cotizador/domain/entities/exchange_rate_entity.dart';
import 'package:app_cambioseguro/features/cotizador/domain/usecases/convert_currency_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'cotizador_event.dart';
part 'cotizador_state.dart';

class CotizadorBloc extends Bloc<CotizadorEvent, CotizadorState> {
  final ConvertCurrencyUsecase convertCurrencyUsecase;

  CotizadorBloc(this.convertCurrencyUsecase) : super(CotizadorInitial()) {
    on<LoadExchangeRate>((event, emit) async {
      emit(CotizadorLoading());

      try {
        await emit.forEach(
          convertCurrencyUsecase.call(),
          onData: (rate) => CotizadorLoaded(
            exchangeRate: rate,
            amount: 0,
            resultBuy: 0,
            resultSell: 0
          ),
          onError: (_, __) => CotizadorError("Error al escuchar Firestore"),
        );
      } catch (e) {
        emit(CotizadorError(e.toString()));
      }
    });

    on<AmountChanged>((event, emit) {
      if (state is CotizadorLoaded) {
        final current = state as CotizadorLoaded;
        final rate = current.exchangeRate;

        final resultSell = convertCurrencyUsecase.solesToDollars(event.amount, rate.salePrice);
        final resultBuy = convertCurrencyUsecase.dollarsToSoles(event.amount, rate.purchasePrice);        

        emit(current.copyWith(amount: event.amount, resultBuy: resultBuy, resultSell: resultSell));
      }
    });
  }
}
