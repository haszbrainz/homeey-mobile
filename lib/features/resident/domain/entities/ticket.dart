import 'package:equatable/equatable.dart';

class TicketLog extends Equatable {
  const TicketLog({
    required this.id,
    required this.ticketId,
    required this.stage,
    required this.label,
    required this.actorName,
    required this.createdAt,
  });

  final String id;
  final String ticketId;
  final int stage;
  final String label;
  final String actorName;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, ticketId, stage, label, actorName, createdAt];
}

class TicketMaterial extends Equatable {
  const TicketMaterial({
    required this.id,
    required this.ticketId,
    required this.itemName,
    required this.amount,
  });

  final String id;
  final String ticketId;
  final String itemName;
  final int amount;

  @override
  List<Object?> get props => [id, ticketId, itemName, amount];
}

class Ticket extends Equatable {
  const Ticket({
    required this.id,
    required this.ticketNumber,
    required this.estateId,
    required this.unitCode,
    this.reporterId,
    this.technicianId,
    required this.technicianName,
    required this.category,
    required this.area,
    required this.location,
    required this.description,
    required this.severity,
    required this.stage,
    this.photoReportUrl,
    this.photoBeforeUrl,
    this.photoAfterUrl,
    required this.checklistAtap,
    required this.checklistAir,
    required this.checklistListrik,
    required this.totalCost,
    this.respondedAt,
    this.finishedAt,
    this.confirmedAt,
    required this.createdAt,
    this.logs = const [],
    this.materials = const [],
  });

  final String id;
  final int ticketNumber;
  final String estateId;
  final String unitCode;
  final String? reporterId;
  final String? technicianId;
  final String technicianName;
  final String category;
  final String area;
  final String location;
  final String description;
  final String severity;
  final int stage;
  final String? photoReportUrl;
  final String? photoBeforeUrl;
  final String? photoAfterUrl;
  final bool checklistAtap;
  final bool checklistAir;
  final bool checklistListrik;
  final int totalCost;
  final DateTime? respondedAt;
  final DateTime? finishedAt;
  final DateTime? confirmedAt;
  final DateTime createdAt;
  final List<TicketLog> logs;
  final List<TicketMaterial> materials;

  bool get isCompleted => confirmedAt != null;
  bool get isWaitingConfirmation => stage == 4 && confirmedAt == null;
  bool get hasPhotoBefore =>
      photoBeforeUrl != null && photoBeforeUrl!.isNotEmpty;
  bool get hasPhotoAfter => photoAfterUrl != null && photoAfterUrl!.isNotEmpty;
  bool get isChecklistComplete =>
      checklistAtap && checklistAir && checklistListrik;
  bool get canTechnicianStart => stage == 2 && hasPhotoBefore;
  bool get canTechnicianFinish =>
      stage == 3 && hasPhotoAfter && isChecklistComplete;

  String get statusLabel {
    if (isCompleted) return 'Selesai';
    if (stage >= 4) return 'Konfirmasi';
    if (stage >= 2) return 'Diproses';
    return 'Menunggu';
  }

  Ticket copyWith({
    int? stage,
    String? photoBeforeUrl,
    String? photoAfterUrl,
    bool? checklistAtap,
    bool? checklistAir,
    bool? checklistListrik,
    int? totalCost,
    List<TicketMaterial>? materials,
    List<TicketLog>? logs,
  }) => Ticket(
    id: id,
    ticketNumber: ticketNumber,
    estateId: estateId,
    unitCode: unitCode,
    reporterId: reporterId,
    technicianId: technicianId,
    technicianName: technicianName,
    category: category,
    area: area,
    location: location,
    description: description,
    severity: severity,
    stage: stage ?? this.stage,
    photoReportUrl: photoReportUrl,
    photoBeforeUrl: photoBeforeUrl ?? this.photoBeforeUrl,
    photoAfterUrl: photoAfterUrl ?? this.photoAfterUrl,
    checklistAtap: checklistAtap ?? this.checklistAtap,
    checklistAir: checklistAir ?? this.checklistAir,
    checklistListrik: checklistListrik ?? this.checklistListrik,
    totalCost: totalCost ?? this.totalCost,
    respondedAt: respondedAt,
    finishedAt: finishedAt,
    confirmedAt: confirmedAt,
    createdAt: createdAt,
    logs: logs ?? this.logs,
    materials: materials ?? this.materials,
  );

  @override
  List<Object?> get props => [
    id,
    ticketNumber,
    unitCode,
    technicianId,
    category,
    area,
    location,
    description,
    severity,
    stage,
    photoBeforeUrl,
    photoAfterUrl,
    checklistAtap,
    checklistAir,
    checklistListrik,
    totalCost,
    confirmedAt,
    logs,
    materials,
  ];
}
