import 'dart:typed_data';

import 'package:homeey_mobile/features/resident/data/datasources/resident_remote_datasource.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/resident/domain/repositories/resident_repository.dart';

class ResidentRepositoryImpl implements ResidentRepository {
  const ResidentRepositoryImpl(this._remoteDataSource);

  final ResidentRemoteDataSource _remoteDataSource;

  @override
  Future<ResidentDashboardData> getDashboard({
    required String estateId,
    required String unitCode,
  }) => _remoteDataSource.getDashboard(estateId: estateId, unitCode: unitCode);

  @override
  Future<List<Ticket>> getUnitTickets() => _remoteDataSource.getUnitTickets();

  @override
  Future<Ticket> createTicket({
    required String category,
    required String location,
    required String description,
    Uint8List? photoBytes,
    String? photoExtension,
  }) => _remoteDataSource.createTicket(
    category: category,
    location: location,
    description: description,
    photoBytes: photoBytes,
    photoExtension: photoExtension,
  );

  @override
  Future<Ticket> confirmTicket(String ticketId) =>
      _remoteDataSource.transitionTicket(ticketId: ticketId, action: 'confirm');

  @override
  Future<Ticket> reopenTicket(String ticketId) =>
      _remoteDataSource.transitionTicket(ticketId: ticketId, action: 'reopen');

  @override
  Future<List<bool>> toggleMaintenanceChecklist({
    required String estateId,
    required String unitCode,
    required int itemIndex,
    required bool isChecked,
  }) => _remoteDataSource.toggleMaintenanceChecklist(
    estateId: estateId,
    unitCode: unitCode,
    itemIndex: itemIndex,
    isChecked: isChecked,
  );
}
