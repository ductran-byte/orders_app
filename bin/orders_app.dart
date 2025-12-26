import 'dart:io';

import 'package:orders_app/order_service.dart';

void main() {
  const rawJson =
      '[{"Item": "A1000","ItemName": "Iphone 15","Price": 1200,"Currency":"USD","Quantity": 1},'
      '{"Item": "A1001","ItemName": "Iphone 16","Price": 1500,"Currency":"USD","Quantity": 1}]';

  final service = OrderService();
  final orders = service.parseOrders(rawJson);

  while (true) {
    print('\n===== MENU =====');
    print('1. Hiển thị danh sách đơn hàng');
    print('2. Thêm đơn hàng mới (và lưu order.json)');
    print('3. Tìm kiếm theo ItemName');
    print('0. Thoát');
    stdout.write('Chọn: ');

    final choice = stdin.readLineSync()?.trim();

    switch (choice) {
      case '1':
        print('\n--- Danh sách đơn hàng ---');
        service.printOrders(orders);
        break;

      case '2':
        final newOrder = service.inputOrderFromStdin();
        orders.add(newOrder);
        print('✅ Đã thêm đơn hàng!');
        service.saveToJsonFile(orders, 'order.json');
        print('💾 Đã lưu file: order.json');
        break;

      case '3':
        stdout.write('Nhập từ khóa ItemName để tìm: ');
        final keyword = stdin.readLineSync()?.trim() ?? '';
        final results = service.searchByItemName(orders, keyword);
        print('\n--- Kết quả tìm kiếm (${results.length}) ---');
        service.printOrders(results);
        break;

      case '0':
        print('Kết thúc chương trình.');
        return;

      default:
        print('Lựa chọn không hợp lệ. Vui lòng chọn 0/1/2/3.');
    }
  }
}
