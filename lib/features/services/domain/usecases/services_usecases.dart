import 'package:homeey_mobile/features/services/domain/entities/service_order.dart';
import 'package:homeey_mobile/features/services/domain/repositories/services_repository.dart';

class GetServiceOrdersUsecase {
  const GetServiceOrdersUsecase(this._repository);

  final ServicesRepository _repository;

  List<ServiceOrder> call({required String unitCode}) =>
      _repository.getOrders(unitCode: unitCode);
}

class CreateServiceOrderUsecase {
  const CreateServiceOrderUsecase(this._repository);

  final ServicesRepository _repository;

  Future<ServiceOrder> call({
    required String serviceCode,
    required String optionCode,
    required int quantity,
    required String unitCode,
    required String scheduleSlot,
    required String note,
  }) => _repository.createOrder(
    serviceCode: serviceCode,
    optionCode: optionCode,
    quantity: quantity,
    unitCode: unitCode,
    scheduleSlot: scheduleSlot,
    note: note,
  );
}

class UpdateServiceOrderStatusUsecase {
  const UpdateServiceOrderStatusUsecase(this._repository);

  final ServicesRepository _repository;

  Future<ServiceOrder?> call({
    required String orderId,
    required String status,
  }) => _repository.updateOrderStatus(orderId: orderId, status: status);
}
