import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/features/services/data/datasources/services_local_datasource.dart';
import 'package:homeey_mobile/features/services/domain/entities/service_order.dart';
import 'package:homeey_mobile/features/services/domain/repositories/services_repository.dart';
import 'package:uuid/uuid.dart';

class ServicesRepositoryImpl implements ServicesRepository {
  ServicesRepositoryImpl(this._localDataSource);

  final ServicesLocalDataSource _localDataSource;
  final _uuid = const Uuid();

  @override
  List<ServiceOrder> getOrders({required String unitCode}) {
    return _localDataSource
        .getAllOrders()
        .where((o) => unitCode.isEmpty || o.unitCode == unitCode)
        .toList();
  }

  @override
  Future<ServiceOrder> createOrder({
    required String serviceCode,
    required String optionCode,
    required int quantity,
    required String unitCode,
    required String scheduleSlot,
    required String note,
  }) async {
    final service = HomeeyConstants.serviceByCode(serviceCode);
    final option = service.options.firstWhere(
      (o) => o.code == optionCode,
      orElse: () => service.options.first,
    );
    final safeQty = quantity.clamp(1, 20);
    final order = ServiceOrder(
      id: _uuid.v4(),
      orderNumber: _localDataSource.nextOrderNumber(),
      serviceCode: service.code,
      serviceName: service.label,
      optionLabel: option.label,
      quantity: safeQty,
      unitLabel: option.unitLabel,
      unitPrice: option.price,
      totalPrice: option.price * safeQty,
      unitCode: unitCode,
      scheduleSlot: scheduleSlot,
      note: note.trim(),
      status: 'diproses',
      createdAt: DateTime.now(),
    );
    await _localDataSource.saveOrder(order);
    return order;
  }

  @override
  Future<ServiceOrder?> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    final all = _localDataSource.getAllOrders();
    for (final order in all) {
      if (order.id == orderId) {
        final updated = order.copyWith(status: status);
        await _localDataSource.saveOrder(updated);
        return updated;
      }
    }
    return null;
  }
}
