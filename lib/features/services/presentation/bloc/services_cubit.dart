import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/features/services/domain/entities/service_order.dart';
import 'package:homeey_mobile/features/services/domain/usecases/services_usecases.dart';

class ServicesState extends Equatable {
  const ServicesState({
    this.orders = const [],
    this.isSubmitting = false,
    this.lastCreatedOrder,
    this.feedbackMessage,
  });

  final List<ServiceOrder> orders;
  final bool isSubmitting;
  final ServiceOrder? lastCreatedOrder;
  final String? feedbackMessage;

  List<ServiceOrder> get activeOrders =>
      orders.where((o) => o.isActive).toList();

  ServicesState copyWith({
    List<ServiceOrder>? orders,
    bool? isSubmitting,
    ServiceOrder? lastCreatedOrder,
    bool clearLastCreated = false,
    String? feedbackMessage,
    bool clearFeedback = false,
  }) => ServicesState(
    orders: orders ?? this.orders,
    isSubmitting: isSubmitting ?? this.isSubmitting,
    lastCreatedOrder: clearLastCreated
        ? null
        : (lastCreatedOrder ?? this.lastCreatedOrder),
    feedbackMessage: clearFeedback
        ? null
        : (feedbackMessage ?? this.feedbackMessage),
  );

  @override
  List<Object?> get props => [
    orders,
    isSubmitting,
    lastCreatedOrder,
    feedbackMessage,
  ];
}

class ServicesCubit extends Cubit<ServicesState> {
  ServicesCubit({
    required GetServiceOrdersUsecase getOrdersUsecase,
    required CreateServiceOrderUsecase createOrderUsecase,
    required UpdateServiceOrderStatusUsecase updateStatusUsecase,
  }) : _getOrders = getOrdersUsecase,
       _createOrder = createOrderUsecase,
       _updateStatus = updateStatusUsecase,
       super(const ServicesState());

  final GetServiceOrdersUsecase _getOrders;
  final CreateServiceOrderUsecase _createOrder;
  final UpdateServiceOrderStatusUsecase _updateStatus;

  void reset() => emit(const ServicesState());

  void load({required String unitCode}) {
    final list = _getOrders(unitCode: unitCode);
    emit(state.copyWith(orders: list));
  }

  Future<ServiceOrder> placeOrder({
    required String serviceCode,
    required String optionCode,
    required int quantity,
    required String unitCode,
    required String scheduleSlot,
    required String note,
  }) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        clearFeedback: true,
        clearLastCreated: true,
      ),
    );
    final created = await _createOrder(
      serviceCode: serviceCode,
      optionCode: optionCode,
      quantity: quantity,
      unitCode: unitCode,
      scheduleSlot: scheduleSlot,
      note: note,
    );
    final updatedList = [created, ...state.orders];
    emit(
      state.copyWith(
        isSubmitting: false,
        orders: updatedList,
        lastCreatedOrder: created,
        feedbackMessage:
            'Pesanan ${created.serviceName} diterima. Petugas segera mengantar ke Blok $unitCode.',
      ),
    );
    return created;
  }

  Future<void> markCompleted(String orderId) async {
    final updated = await _updateStatus(orderId: orderId, status: 'selesai');
    if (updated == null) return;
    emit(
      state.copyWith(
        orders: state.orders
            .map((o) => o.id == updated.id ? updated : o)
            .toList(),
        feedbackMessage: 'Pesanan ${updated.serviceName} ditandai selesai.',
      ),
    );
  }

  Future<void> cancelOrder(String orderId) async {
    final updated = await _updateStatus(orderId: orderId, status: 'dibatalkan');
    if (updated == null) return;
    emit(
      state.copyWith(
        orders: state.orders
            .map((o) => o.id == updated.id ? updated : o)
            .toList(),
        feedbackMessage: 'Pesanan ${updated.serviceName} dibatalkan.',
      ),
    );
  }

  void clearFeedback() =>
      emit(state.copyWith(clearFeedback: true, clearLastCreated: true));
}
