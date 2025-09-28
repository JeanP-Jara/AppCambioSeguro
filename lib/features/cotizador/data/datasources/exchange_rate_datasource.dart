import 'package:app_cambioseguro/core/network/http_service.dart';
import 'package:app_cambioseguro/features/cotizador/data/models/exchange_rate_model.dart';

abstract class ExchangeRateDataSource {
  Stream<ExchangeRateModel> getExchangeRate();
}

class ExchangeRateDataSourceImpl implements ExchangeRateDataSource {
  //final FirebaseFirestore firestore;
  final HttpService client = HttpService(enableLogging: true);

  ExchangeRateDataSourceImpl();

  @override
  Stream<ExchangeRateModel> getExchangeRate() {
    return Stream.value(ExchangeRateModel(purchasePrice: 3.4810, salePrice: 3.5080));
    /* return firestore
        .collection('rates')
        .doc('awaOMswZ8JGxjmHCpVZ4')
        .snapshots()
        .map((snapshot) {
      final data = snapshot.data();
      if (data != null) {
        return ExchangeRateModel.fromJson(data);
      } else {
        throw Exception("Documento vacío");
      }
    }); */
  }
}