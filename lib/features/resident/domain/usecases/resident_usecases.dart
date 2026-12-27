import 'dart:typed_data';

import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/resident/domain/repositories/resident_repository.dart';

class GetResidentDashboardUsecase {
  const GetResidentDashboardUsecase(this._repository);
  final ResidentRepository _repository;

  Future<ResidentDashboardData> call({
    required String estateId,
    required String unitCode,
  }) => _repository.getDashboard(estateId: estateId, unitCode: unitCode);
}

class GetResidentTicketsUsecase {
  const GetResidentTicketsUsecase(this._repository);
  final ResidentRepository _repository;

  Future<List<Ticket>> call() => _repository.getUnitTickets();
}

class CreateTicketUsecase {
  const CreateTicketUsecase(this._repository);
  final ResidentRepository _repository;

  Future<Ticket> call({
    required String category,
    required String location,
    required String description,
    Uint8List? photoBytes,
    String? photoExtension,
  }) => _repository.createTicket(
    category: category,
    location: location,
    description: description,
    photoBytes: photoBytes,
    photoExtension: photoExtension,
  );
}

class ConfirmTicketUsecase {
  const ConfirmTicketUsecase(this._repository);
  final ResidentRepository _repository;

  Future<Ticket> call(String ticketId) => _repository.confirmTicket(ticketId);
}

class ReopenTicketUsecase {
  const ReopenTicketUsecase(this._repository);
  final ResidentRepository _repository;

  Future<Ticket> call(String ticketId) => _repository.reopenTicket(ticketId);
}

class ToggleMaintenanceChecklistUsecase {
  const ToggleMaintenanceChecklistUsecase(this._repository);
  final ResidentRepository _repository;

  Future<List<bool>> call({
    required String estateId,
    required String unitCode,
    required int itemIndex,
    required bool isChecked,
  }) => _repository.toggleMaintenanceChecklist(
    estateId: estateId,
    unitCode: unitCode,
    itemIndex: itemIndex,
    isChecked: isChecked,
  );
}
