import 'package:homeey_mobile/features/auth/domain/entities/unit_occupant_record.dart';

class UnitOccupantRecordModel extends UnitOccupantRecord {
  const UnitOccupantRecordModel({
    required super.id,
    required super.unitCode,
    required super.occupantName,
    required super.residentType,
    super.contactEmail,
    super.contactPhone,
    required super.startedAt,
    super.endedAt,
    required super.handoverNote,
  });

  factory UnitOccupantRecordModel.fromJson(Map<String, dynamic> json) =>
      UnitOccupantRecordModel(
        id: json['id']?.toString() ?? '',
        unitCode: json['unit_code'] as String? ?? '',
        occupantName: json['occupant_name'] as String? ?? '',
        residentType: json['resident_type'] as String? ?? 'pemilik',
        contactEmail: json['contact_email'] as String?,
        contactPhone: json['contact_phone'] as String?,
        startedAt:
            DateTime.tryParse(json['started_at']?.toString() ?? '') ??
            DateTime.now(),
        endedAt: json['ended_at'] != null
            ? DateTime.tryParse(json['ended_at'].toString())
            : null,
        handoverNote: json['handover_note'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'unit_code': unitCode,
    'occupant_name': occupantName,
    'resident_type': residentType,
    'contact_email': contactEmail,
    'contact_phone': contactPhone,
    'started_at': startedAt.toUtc().toIso8601String(),
    'ended_at': endedAt?.toUtc().toIso8601String(),
    'handover_note': handoverNote,
  };
}
