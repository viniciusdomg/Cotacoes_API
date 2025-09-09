import 'package:cotacoes/model/currency.dart';
import 'package:cotacoes/model/stock.dart';

class Results{
  final String? currenciesSource;
  final Map<String, Currency> currencies;
  final Map<String, Stock> stocks;

  Results({
    this.currenciesSource,
    required this.currencies,
    required this.stocks,
  });

  factory Results.fromJson(Map<String, dynamic> json) {
    final currenciesJson = (json['currencies'] as Map<String, dynamic>?) ?? {};
    final source = currenciesJson['source'] as String?;
    final Map<String, Currency> currenciesMap = {};
    currenciesJson.forEach((key, value) {
      if (key == 'source') return; // skip source key
      if (value is Map<String, dynamic>) {
        currenciesMap[key] = Currency.fromJson(value);
      }
    });

    final stocksJson = (json['stocks'] as Map<String, dynamic>?) ?? {};
    final stocksMap = stocksJson.map<String, Stock>((k, v) {
      return MapEntry(k, Stock.fromJson(v as Map<String, dynamic>));
    });

    return Results(
      currenciesSource: source,
      currencies: currenciesMap,
      stocks: stocksMap,
    );
  }

  @override
  String toString() {
    return 'Results(currenciesSource: $currenciesSource, currencies: $currencies, stocks: $stocks)';
  }
}