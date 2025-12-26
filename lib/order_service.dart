import 'dart:convert';
import 'dart:io';

import 'order.dart';

class OrderService {
  List<Order> parseOrders(String rawJson) {
    final decoded = jsonDecode(rawJson) as List<dynamic>;
    return decoded
        .map((e) => Order.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  void printOrders(List<Order> orders) {
    if (orders.isEmpty) {
      print('Danh sách đơn hàng trống.');
      return;
    }

    print('Item   | ItemName                | Price (Currency)     | Qty');
    print('------ | ----------------------- | -------------------- | ---');

    for (final o in orders) {
      final priceStr = '${o.price.toStringAsFixed(2)} ${o.currency}';
      print(
        '${o.item.padRight(6)} | '
            '${o.itemName.padRight(23)} | '
            '${priceStr.padRight(20)} | '
            '${o.quantity}',
      );
    }
  }

  Order inputOrderFromStdin() {
    print('\n--- Nhập đơn hàng mới ---');
    final item = _readNonEmpty('Nhập Item');
    final itemName = _readNonEmpty('Nhập ItemName');
    final price = _readDouble('Nhập Price');
    final currency = _readNonEmpty('Nhập Currency');
    final quantity = _readInt('Nhập Quantity');

    return Order(
      item: item,
      itemName: itemName,
      price: price,
      currency: currency,
      quantity: quantity,
    );
  }

  List<Order> searchByItemName(List<Order> orders, String keyword) {
    final k = keyword.trim().toLowerCase();
    return orders.where((o) => o.itemName.toLowerCase().contains(k)).toList();
  }

  void saveToJsonFile(List<Order> orders, String path) {
    final data = orders.map((o) => o.toJson()).toList();
    final prettyJson = const JsonEncoder.withIndent('  ').convert(data);
    File(path).writeAsStringSync(prettyJson);
  }

  // ===== Helpers đọc input =====
  String _readNonEmpty(String label) {
    while (true) {
      stdout.write('$label: ');
      final input = stdin.readLineSync();
      if (input != null && input.trim().isNotEmpty) return input.trim();
      print('Không được để trống. Vui lòng nhập lại.');
    }
  }

  double _readDouble(String label) {
    while (true) {
      final s = _readNonEmpty(label);
      final v = double.tryParse(s);
      if (v != null) return v;
      print('Không hợp lệ. Hãy nhập số (vd: 1200 hoặc 1200.5).');
    }
  }

  int _readInt(String label) {
    while (true) {
      final s = _readNonEmpty(label);
      final v = int.tryParse(s);
      if (v != null) return v;
      print('Không hợp lệ. Hãy nhập số nguyên (vd: 1, 2, 3).');
    }
  }
}
