class Currency {
  String name;
  double? buy;
  double? sell;
  double? variation;

  Currency({
    required this.name,
    this.buy,
    this.sell,
    this.variation,
  });

  factory Currency.fromJson(Map<String, dynamic> json) {
    return Currency(
      name: json['name'] as String,
      buy: (json['buy'] as num?)?.toDouble(),
      sell: (json['sell'] as num?)?.toDouble(),
      variation: (json['variation'] as num?)?.toDouble(),
    );
  }

  @override
  String toString() {
    return "name: $name, buy: $buy, sell: $sell, variation: $variation";
  }
}