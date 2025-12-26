class Order {
  final String item;
  final String itemName;
  final double price;
  final String currency;
  final int quantity;

  Order({
    required this.item,
    required this.itemName,
    required this.price,
    required this.currency,
    required this.quantity,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      item: (json['Item'] ?? '').toString(),
      itemName: (json['ItemName'] ?? '').toString(),
      price: (json['Price'] as num).toDouble(),
      currency: (json['Currency'] ?? '').toString(),
      quantity: (json['Quantity'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() => {
    'Item': item,
    'ItemName': itemName,
    'Price': price,
    'Currency': currency,
    'Quantity': quantity,
  };
}
