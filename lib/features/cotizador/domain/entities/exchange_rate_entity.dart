enum TypeAction {
  compra,
  venta
}
class ExchangeRateEntity {
  final TypeAction typeAction = TypeAction.compra; 
  final double purchasePrice;
  final double salePrice;

  const ExchangeRateEntity({    
    required this.purchasePrice,
    required this.salePrice,
  });
}