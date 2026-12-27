import 'package:hive_flutter/hive_flutter.dart';
import 'package:homeey_mobile/features/services/domain/entities/service_order.dart';

abstract class ServicesLocalDataSource {
  List<ServiceOrder> getAllOrders();
  Future<void> saveOrder(ServiceOrder order);
  int nextOrderNumber();
}

class ServicesLocalDataSourceImpl implements ServicesLocalDataSource {
  ServicesLocalDataSourceImpl(this._ordersBox);

  static const String ordersBoxName = 'homeey_service_orders';
  static const String _seqKey = '__order_seq__';

  final Box<dynamic> _ordersBox;

  @override
  List<ServiceOrder> getAllOrders() {
    final orders = <ServiceOrder>[];
    for (final key in _ordersBox.keys) {
      if (key == _seqKey) continue;
      final raw = _ordersBox.get(key);
      if (raw is Map) {
        orders.add(ServiceOrder.fromJson(Map<String, dynamic>.from(raw)));
      }
    }
    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return orders;
  }

  @override
  Future<void> saveOrder(ServiceOrder order) async {
    await _ordersBox.put(order.id, order.toJson());
  }

  @override
  int nextOrderNumber() {
    final current = (_ordersBox.get(_seqKey) as num?)?.toInt() ?? 4100;
    final next = current + 1;
    _ordersBox.put(_seqKey, next);
    return next;
  }
}
