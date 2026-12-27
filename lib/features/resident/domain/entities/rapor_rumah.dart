import 'package:equatable/equatable.dart';

class RaporRumah extends Equatable {
  const RaporRumah({
    required this.unitCode,
    required this.total,
    required this.band,
    required this.atap,
    required this.dinding,
    required this.air,
    required this.listrik,
  });

  final String unitCode;
  final int total;
  final String band;
  final int atap;
  final int dinding;
  final int air;
  final int listrik;

  factory RaporRumah.perfect(String unitCode) => RaporRumah(
    unitCode: unitCode,
    total: 100,
    band: 'Baik',
    atap: 100,
    dinding: 100,
    air: 100,
    listrik: 100,
  );

  @override
  List<Object?> get props => [
    unitCode,
    total,
    band,
    atap,
    dinding,
    air,
    listrik,
  ];
}

class UnitInfo extends Equatable {
  const UnitInfo({
    required this.unitCode,
    required this.handoverDate,
    required this.warrantyEndDate,
    required this.nextInspectionDate,
    required this.managerPhone,
  });

  final String unitCode;
  final DateTime handoverDate;
  final DateTime warrantyEndDate;
  final DateTime nextInspectionDate;
  final String managerPhone;

  @override
  List<Object?> get props => [
    unitCode,
    handoverDate,
    warrantyEndDate,
    nextInspectionDate,
    managerPhone,
  ];
}

class EstateAnnouncement extends Equatable {
  const EstateAnnouncement({
    required this.id,
    required this.icon,
    required this.title,
    required this.scheduleLabel,
  });

  final String id;
  final String icon;
  final String title;
  final String scheduleLabel;

  @override
  List<Object?> get props => [id, icon, title, scheduleLabel];
}

class ResidentDashboardData extends Equatable {
  const ResidentDashboardData({
    required this.rapor,
    required this.unitInfo,
    required this.announcements,
    required this.maintenanceChecklist,
    required this.activeTicketCount,
    required this.completedTicketCount,
  });

  final RaporRumah rapor;
  final UnitInfo unitInfo;
  final List<EstateAnnouncement> announcements;
  final List<bool> maintenanceChecklist;
  final int activeTicketCount;
  final int completedTicketCount;

  @override
  List<Object?> get props => [
    rapor,
    unitInfo,
    announcements,
    maintenanceChecklist,
    activeTicketCount,
    completedTicketCount,
  ];
}
