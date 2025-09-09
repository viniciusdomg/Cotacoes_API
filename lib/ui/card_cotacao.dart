import 'package:cotacoes/model/currency.dart';
import 'package:flutter/material.dart';

class CardCotacao extends StatelessWidget {
  const CardCotacao({
    super.key,
    required this.currencies,
  });

  final Map<String, Currency> currencies;

  String getVariationSinal(Currency currency) {
    if (currency.variation == null) {
      return '';
    }

    if (currency.variation! > 0) {
      return '+${currency.variation.toString()}';
    }

    return currency.variation.toString();
  }

  String getBuyNotNull(Currency currency) {
    if (currency.buy == null) {
      return '--';
    }

    return currency.buy.toString();
  }

  @override
  Widget build(BuildContext context) {
    final usdCurrency = currencies['USD'];

    if (usdCurrency == null) {
      return SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                usdCurrency.name,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                getBuyNotNull(usdCurrency),
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
              Text(
                getVariationSinal(usdCurrency),
                style: TextStyle(
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
