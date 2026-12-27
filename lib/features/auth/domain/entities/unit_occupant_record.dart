import 'package:equatable/equatable.dart';

class UnitOccupantRecord extends Equatable {
  const UnitOccupantRecord({
    required this.id,
    required this.unitCode,
    required this.occupantName,
    required this.residentType,
    this.contactEmail,
    this.contactPhone,
    required this.startedAt,
    this.endedAt,
    required this.handoverNote,
  });

  final String id;
  final String unitCode;
  final String occupantName;
  final String residentType; // 'pemilik' | 'penyewa'
  final String? contactEmail;
  final String? contactPhone;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String handoverNote;

  bool get isCurrent => endedAt == null;

  String get residentTypeLabel =>
      residentType == 'penyewa' ? 'Penyewa' : 'Pemilik';

  @override
  List<Object?> get props => [
    id,
    unitCode,
    occupantName,
    residentType,
    contactEmail,
    contactPhone,
    startedAt,
    endedAt,
    handoverNote,
  ];
}
