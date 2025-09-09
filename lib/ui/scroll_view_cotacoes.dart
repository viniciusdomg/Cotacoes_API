import 'package:cotacoes/model/currency.dart';
import 'package:flutter/material.dart';

class ScrollViewCotacoes extends StatelessWidget {
  const ScrollViewCotacoes({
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
    final otherCurrencies = currencies.entries
      .where((entry) => entry.key != 'USD').toList();

    if(otherCurrencies.isEmpty){
      return const Center(child: Text('Nenhuma cotação de moeda disponível'),);
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: otherCurrencies.map((entry) {
          final Currency currencyData = entry.value;

          return Card(
            elevation: 6,
            child: Container(
              width: 100,
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    currencyData.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    getBuyNotNull(currencyData),
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(getVariationSinal(currencyData)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
