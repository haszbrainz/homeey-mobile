import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';

class TicketLogModel extends TicketLog {
  const TicketLogModel({
    required super.id,
    required super.ticketId,
    required super.stage,
    required super.label,
    required super.actorName,
    required super.createdAt,
  });

  factory TicketLogModel.fromJson(Map<String, dynamic> json) => TicketLogModel(
    id: json['id'] as String? ?? '',
    ticketId: json['ticket_id'] as String? ?? '',
    stage: (json['stage'] as num?)?.toInt() ?? 0,
    label: json['label'] as String? ?? '',
    actorName: json['actor_name'] as String? ?? 'Sistem',
    createdAt:
        DateTime.tryParse(json['created_at'] as String? ?? '') ??
        DateTime.now(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'ticket_id': ticketId,
    'stage': stage,
    'label': label,
    'actor_name': actorName,
    'created_at': createdAt.toIso8601String(),
  };
}

class TicketMaterialModel extends TicketMaterial {
  const TicketMaterialModel({
    required super.id,
    required super.ticketId,
    required super.itemName,
    required super.amount,
  });

  factory TicketMaterialModel.fromJson(Map<String, dynamic> json) =>
      TicketMaterialModel(
        id: json['id'] as String? ?? '',
        ticketId: json['ticket_id'] as String? ?? '',
        itemName: json['item_name'] as String? ?? '',
        amount: (json['amount'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'ticket_id': ticketId,
    'item_name': itemName,
    'amount': amount,
  };
}

class TicketModel extends Ticket {
  const TicketModel({
    required super.id,
    required super.ticketNumber,
    required super.estateId,
    required super.unitCode,
    super.reporterId,
    super.technicianId,
    required super.technicianName,
    required super.category,
    required super.area,
    required super.location,
    required super.description,
    required super.severity,
    required super.stage,
    super.photoReportUrl,
    super.photoBeforeUrl,
    super.photoAfterUrl,
    required super.checklistAtap,
    required super.checklistAir,
    required super.checklistListrik,
    required super.totalCost,
    super.respondedAt,
    super.finishedAt,
    super.confirmedAt,
    required super.createdAt,
    super.logs = const [],
    super.materials = const [],
  });

  factory TicketModel.fromJson(Map<String, dynamic> json) {
    final rawLogs = json['ticket_logs'] as List<dynamic>? ?? const [];
    final rawMats = json['ticket_materials'] as List<dynamic>? ?? const [];
    final parsedLogs =
        rawLogs
            .whereType<Map<String, dynamic>>()
            .map(TicketLogModel.fromJson)
            .toList()
          ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    final parsedMats = rawMats
        .whereType<Map<String, dynamic>>()
        .map(TicketMaterialModel.fromJson)
        .toList();

    return TicketModel(
      id: json['id'] as String,
      ticketNumber: (json['ticket_number'] as num?)?.toInt() ?? 0,
      estateId: json['estate_id'] as String? ?? '',
      unitCode: json['unit_code'] as String? ?? '',
      reporterId: json['reporter_id'] as String?,
      technicianId: json['technician_id'] as String?,
      technicianName: json['technician_name'] as String? ?? '',
      category: json['category'] as String? ?? 'lainnya',
      area: json['area'] as String? ?? 'dinding',
      location: json['location'] as String? ?? 'Ruang Tamu',
      description: json['description'] as String? ?? '',
      severity: json['severity'] as String? ?? 'sedang',
      stage: (json['stage'] as num?)?.toInt() ?? 0,
      photoReportUrl: json['photo_report_url'] as String?,
      photoBeforeUrl: json['photo_before_url'] as String?,
      photoAfterUrl: json['photo_after_url'] as String?,
      checklistAtap: json['checklist_atap'] as bool? ?? false,
      checklistAir: json['checklist_air'] as bool? ?? false,
      checklistListrik: json['checklist_listrik'] as bool? ?? false,
      totalCost: (json['total_cost'] as num?)?.toInt() ?? 0,
      respondedAt: DateTime.tryParse(json['responded_at'] as String? ?? ''),
      finishedAt: DateTime.tryParse(json['finished_at'] as String? ?? ''),
      confirmedAt: DateTime.tryParse(json['confirmed_at'] as String? ?? ''),
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      logs: parsedLogs,
      materials: parsedMats,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'ticket_number': ticketNumber,
    'estate_id': estateId,
    'unit_code': unitCode,
    'reporter_id': reporterId,
    'technician_id': technicianId,
    'technician_name': technicianName,
    'category': category,
    'area': area,
    'location': location,
    'description': description,
    'severity': severity,
    'stage': stage,
    'photo_report_url': photoReportUrl,
    'photo_before_url': photoBeforeUrl,
    'photo_after_url': photoAfterUrl,
    'checklist_atap': checklistAtap,
    'checklist_air': checklistAir,
    'checklist_listrik': checklistListrik,
    'total_cost': totalCost,
    'responded_at': respondedAt?.toIso8601String(),
    'finished_at': finishedAt?.toIso8601String(),
    'confirmed_at': confirmedAt?.toIso8601String(),
    'created_at': createdAt.toIso8601String(),
    'ticket_logs': logs
        .map(
          (l) => TicketLogModel(
            id: l.id,
            ticketId: l.ticketId,
            stage: l.stage,
            label: l.label,
            actorName: l.actorName,
            createdAt: l.createdAt,
          ).toJson(),
        )
        .toList(),
    'ticket_materials': materials
        .map(
          (m) => TicketMaterialModel(
            id: m.id,
            ticketId: m.ticketId,
            itemName: m.itemName,
            amount: m.amount,
          ).toJson(),
        )
        .toList(),
  };
}
