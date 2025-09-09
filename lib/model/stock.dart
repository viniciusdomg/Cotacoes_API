class Stock {
  String name;
  String? location;
  double? points;
  double? variation;

  Stock({
    required this.name,
    this.location,
    this.points,
    this.variation,
  });

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      name: json['name'] as String,
      location: json['location'] as String?,
      points: (json['points'] as num?)?.toDouble(),
      variation: (json['variation'] as num?)?.toDouble(),
    );
  }

  @override
  String toString() {
    return "name: $name, location: $location, points: $points, variation: $variation";
  }
}