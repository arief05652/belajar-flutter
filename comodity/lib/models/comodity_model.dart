class ComodityModel {
  final String name;
  final double price;
  final String symbol;
  final DateTime updatedAt;
  final String updatedAtReadable;

  ComodityModel({
    required this.name,
    required this.price,
    required this.symbol,
    required this.updatedAt,
    required this.updatedAtReadable,
  });

  factory ComodityModel.fromJson(Map<String, dynamic> json) => ComodityModel(
    name: json["name"],
    price: json["price"]?.toDouble(),
    symbol: json["symbol"],
    updatedAt: DateTime.parse(json["updatedAt"]),
    updatedAtReadable: json["updatedAtReadable"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "price": price,
    "symbol": symbol,
    "updatedAt": updatedAt.toIso8601String(),
    "updatedAtReadable": updatedAtReadable,
  };
}
