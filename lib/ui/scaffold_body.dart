import 'package:flutter/material.dart';
import 'package:cotacoes/model/results.dart';
import 'package:cotacoes/ui/card_cotacao.dart';
import 'package:cotacoes/ui/scroll_view_cotacoes.dart';
import 'package:cotacoes/ui/row_bolsa_valores.dart';

class Scaffoldbody extends StatelessWidget {
  const Scaffoldbody({super.key, required this.results});

  final Results results;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardCotacao(currencies: results.currencies,),
          SizedBox(height: 20.0),
          const Text(
            'Outras moedas',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ScrollViewCotacoes(currencies: results.currencies,),
          const SizedBox(height: 20),
          const Text(
            'Bolsa de valores',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8,),
          RowBolsaValores(stocks: results.stocks,)
        ]
      )
    );
  }
}


