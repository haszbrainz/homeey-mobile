import 'package:homeey_mobile/features/safety/domain/entities/safety_report.dart';

abstract class SafetyRepository {
  Future<List<SafetyReport>> getMySafetyReports();
  Future<List<SafetyReport>> getSecurityReports();

  Future<SafetyReport> sendSos({
    required String reportType,
    required String note,
  });

  Future<SafetyReport> sendObservation({
    required String reportType,
    required String targetLocation,
    required String description,
    required bool isAnonymous,
  });

  Future<SafetyReport> advanceSafetyReport(String reportId);

  Stream<SafetyReport> watchSecurityEvents();
}
