import 'package:homeey_mobile/features/safety/data/datasources/safety_remote_datasource.dart';
import 'package:homeey_mobile/features/safety/domain/entities/safety_report.dart';
import 'package:homeey_mobile/features/safety/domain/repositories/safety_repository.dart';

class SafetyRepositoryImpl implements SafetyRepository {
  const SafetyRepositoryImpl(this._remoteDataSource);

  final SafetyRemoteDataSource _remoteDataSource;

  @override
  Future<List<SafetyReport>> getMySafetyReports() =>
      _remoteDataSource.getMySafetyReports();

  @override
  Future<List<SafetyReport>> getSecurityReports() =>
      _remoteDataSource.getSecurityReports();

  @override
  Future<SafetyReport> sendSos({
    required String reportType,
    required String note,
  }) => _remoteDataSource.sendSos(reportType: reportType, note: note);

  @override
  Future<SafetyReport> sendObservation({
    required String reportType,
    required String targetLocation,
    required String description,
    required bool isAnonymous,
  }) => _remoteDataSource.sendObservation(
    reportType: reportType,
    targetLocation: targetLocation,
    description: description,
    isAnonymous: isAnonymous,
  );

  @override
  Future<SafetyReport> advanceSafetyReport(String reportId) =>
      _remoteDataSource.advanceSafetyReport(reportId);

  @override
  Stream<SafetyReport> watchSecurityEvents() =>
      _remoteDataSource.watchSecurityEvents();
}
