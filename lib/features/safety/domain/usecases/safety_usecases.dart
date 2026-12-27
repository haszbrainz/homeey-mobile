import 'package:homeey_mobile/features/safety/domain/entities/safety_report.dart';
import 'package:homeey_mobile/features/safety/domain/repositories/safety_repository.dart';

class GetMySafetyReportsUsecase {
  const GetMySafetyReportsUsecase(this._repository);
  final SafetyRepository _repository;
  Future<List<SafetyReport>> call() => _repository.getMySafetyReports();
}

class GetSecurityReportsUsecase {
  const GetSecurityReportsUsecase(this._repository);
  final SafetyRepository _repository;
  Future<List<SafetyReport>> call() => _repository.getSecurityReports();
}

class SendSosUsecase {
  const SendSosUsecase(this._repository);
  final SafetyRepository _repository;
  Future<SafetyReport> call({
    required String reportType,
    required String note,
  }) => _repository.sendSos(reportType: reportType, note: note);
}

class SendObservationUsecase {
  const SendObservationUsecase(this._repository);
  final SafetyRepository _repository;
  Future<SafetyReport> call({
    required String reportType,
    required String targetLocation,
    required String description,
    required bool isAnonymous,
  }) => _repository.sendObservation(
    reportType: reportType,
    targetLocation: targetLocation,
    description: description,
    isAnonymous: isAnonymous,
  );
}

class AdvanceSafetyReportUsecase {
  const AdvanceSafetyReportUsecase(this._repository);
  final SafetyRepository _repository;
  Future<SafetyReport> call(String reportId) =>
      _repository.advanceSafetyReport(reportId);
}

class WatchSecurityEventsUsecase {
  const WatchSecurityEventsUsecase(this._repository);
  final SafetyRepository _repository;
  Stream<SafetyReport> call() => _repository.watchSecurityEvents();
}
