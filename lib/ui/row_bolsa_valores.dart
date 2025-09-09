import 'package:cotacoes/model/stock.dart';
import 'package:flutter/material.dart';

class RowBolsaValores extends StatelessWidget {
  const RowBolsaValores({
    super.key,
    required this.stocks,
  });

  final Map<String, Stock> stocks;

  String getVariationSinal(Stock stock) {
    if (stock.variation == null) {
      return '';
    }

    if (stock.variation! > 0) {
      return '+${stock.variation.toString()}';
    }

    return stock.variation.toString();
  }

  String getLocationNotNull(Stock stock){
    if(stock.location == null){
      return "--";
    }
    return stock.location!;
  }

  @override
  Widget build(BuildContext context) {
    if(stocks.isEmpty){
      return const Center(child: Text("Sem dados da bolsa para mostrar"));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: stocks.entries.map((entry) {
          final Stock stockData = entry.value;

          return Padding(padding: EdgeInsets.only(right: 10, left: 10),
            child: SizedBox(
              width: 120,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    stockData.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    getLocationNotNull(stockData),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    getVariationSinal(stockData),
                    style: TextStyle(
                      fontSize: 12,
                    ),
                  )
                ],
              ),
            )
          );
        }).toList(),
      )
    );
  }
}
