import 'package:homeey_mobile/features/services/domain/entities/service_order.dart';

abstract class ServicesRepository {
  List<ServiceOrder> getOrders({required String unitCode});

  Future<ServiceOrder> createOrder({
    required String serviceCode,
    required String optionCode,
    required int quantity,
    required String unitCode,
    required String scheduleSlot,
    required String note,
  });

  Future<ServiceOrder?> updateOrderStatus({
    required String orderId,
    required String status,
  });
}
