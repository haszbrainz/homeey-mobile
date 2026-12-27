import 'package:equatable/equatable.dart';

class OfflineQueueItem extends Equatable {
  const OfflineQueueItem({
    required this.idempotencyKey,
    required this.ticketId,
    required this.actionType,
    required this.payload,
    this.localFilePath,
    this.status = 'pending',
    required this.createdAt,
  });

  final String idempotencyKey;
  final String ticketId;
  final String actionType;
  final Map<String, dynamic> payload;
  final String? localFilePath;
  final String status;
  final DateTime createdAt;

  factory OfflineQueueItem.fromJson(Map<String, dynamic> json) =>
      OfflineQueueItem(
        idempotencyKey: json['idempotency_key'] as String,
        ticketId: json['ticket_id'] as String,
        actionType: json['action_type'] as String,
        payload: Map<String, dynamic>.from(json['payload'] as Map? ?? const {}),
        localFilePath: json['local_file_path'] as String?,
        status: json['status'] as String? ?? 'pending',
        createdAt:
            DateTime.tryParse(json['created_at'] as String? ?? '') ??
            DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
    'idempotency_key': idempotencyKey,
    'ticket_id': ticketId,
    'action_type': actionType,
    'payload': payload,
    'local_file_path': localFilePath,
    'status': status,
    'created_at': createdAt.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    idempotencyKey,
    ticketId,
    actionType,
    payload,
    localFilePath,
    status,
    createdAt,
  ];
}
