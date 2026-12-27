import 'package:equatable/equatable.dart';

class ServiceOrder extends Equatable {
  const ServiceOrder({
    required this.id,
    required this.orderNumber,
    required this.serviceCode,
    required this.serviceName,
    required this.optionLabel,
    required this.quantity,
    required this.unitLabel,
    required this.unitPrice,
    required this.totalPrice,
    required this.unitCode,
    required this.scheduleSlot,
    required this.note,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final int orderNumber;
  final String serviceCode;
  final String serviceName;
  final String optionLabel;
  final int quantity;
  final String unitLabel;
  final int unitPrice;
  final int totalPrice;
  final String unitCode;
  final String scheduleSlot;
  final String note;

  /// 'diproses' | 'selesai' | 'dibatalkan'
  final String status;
  final DateTime createdAt;

  bool get isActive => status == 'diproses';
  bool get isCompleted => status == 'selesai';

  String get statusLabel => switch (status) {
    'selesai' => 'Selesai',
    'dibatalkan' => 'Dibatalkan',
    _ => 'Diproses',
  };

  ServiceOrder copyWith({String? status}) => ServiceOrder(
    id: id,
    orderNumber: orderNumber,
    serviceCode: serviceCode,
    serviceName: serviceName,
    optionLabel: optionLabel,
    quantity: quantity,
    unitLabel: unitLabel,
    unitPrice: unitPrice,
    totalPrice: totalPrice,
    unitCode: unitCode,
    scheduleSlot: scheduleSlot,
    note: note,
    status: status ?? this.status,
    createdAt: createdAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'order_number': orderNumber,
    'service_code': serviceCode,
    'service_name': serviceName,
    'option_label': optionLabel,
    'quantity': quantity,
    'unit_label': unitLabel,
    'unit_price': unitPrice,
    'total_price': totalPrice,
    'unit_code': unitCode,
    'schedule_slot': scheduleSlot,
    'note': note,
    'status': status,
    'created_at': createdAt.toUtc().toIso8601String(),
  };

  factory ServiceOrder.fromJson(Map<String, dynamic> json) => ServiceOrder(
    id: json['id'] as String? ?? '',
    orderNumber: (json['order_number'] as num?)?.toInt() ?? 1001,
    serviceCode: json['service_code'] as String? ?? 'galon_gas',
    serviceName: json['service_name'] as String? ?? 'Pesan Galon',
    optionLabel: json['option_label'] as String? ?? '',
    quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    unitLabel: json['unit_label'] as String? ?? 'item',
    unitPrice: (json['unit_price'] as num?)?.toInt() ?? 0,
    totalPrice: (json['total_price'] as num?)?.toInt() ?? 0,
    unitCode: json['unit_code'] as String? ?? '-',
    scheduleSlot: json['schedule_slot'] as String? ?? 'Secepatnya',
    note: json['note'] as String? ?? '',
    status: json['status'] as String? ?? 'diproses',
    createdAt:
        DateTime.tryParse(json['created_at'] as String? ?? '') ??
        DateTime.now(),
  );

  @override
  List<Object?> get props => [
    id,
    orderNumber,
    serviceCode,
    optionLabel,
    quantity,
    totalPrice,
    unitCode,
    scheduleSlot,
    note,
    status,
    createdAt,
  ];
}
