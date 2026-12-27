import 'dart:typed_data';

import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/technician/domain/entities/offline_queue_item.dart';
import 'package:homeey_mobile/features/technician/domain/repositories/technician_repository.dart';

class GetTechnicianTasksUsecase {
  const GetTechnicianTasksUsecase(this._repository);
  final TechnicianRepository _repository;

  Future<List<Ticket>> call() => _repository.getAssignedTasks();
}

class ToggleTechnicianOfflineModeUsecase {
  const ToggleTechnicianOfflineModeUsecase(this._repository);
  final TechnicianRepository _repository;

  bool get isOffline => _repository.isOfflineMode;
  List<OfflineQueueItem> get pendingQueue => _repository.getPendingQueue();

  Future<void> setOffline(bool value) => _repository.setOfflineMode(value);
  Future<int> sync() => _repository.syncOfflineQueue();
}

class SaveTaskPhotoUsecase {
  const SaveTaskPhotoUsecase(this._repository);
  final TechnicianRepository _repository;

  Future<Ticket> call({
    required Ticket ticket,
    required bool isBefore,
    required Uint8List bytes,
  }) => _repository.savePhoto(ticket: ticket, isBefore: isBefore, bytes: bytes);
}

class UpdateTaskChecklistUsecase {
  const UpdateTaskChecklistUsecase(this._repository);
  final TechnicianRepository _repository;

  Future<Ticket> call({
    required Ticket ticket,
    required bool atap,
    required bool air,
    required bool listrik,
  }) => _repository.updateChecklist(
    ticket: ticket,
    atap: atap,
    air: air,
    listrik: listrik,
  );
}

class AddTaskMaterialUsecase {
  const AddTaskMaterialUsecase(this._repository);
  final TechnicianRepository _repository;

  Future<Ticket> call({
    required Ticket ticket,
    required String itemName,
    required int amount,
  }) => _repository.addMaterial(
    ticket: ticket,
    itemName: itemName,
    amount: amount,
  );
}

class StartTaskUsecase {
  const StartTaskUsecase(this._repository);
  final TechnicianRepository _repository;

  Future<({Ticket ticket, bool queuedOffline})> call(Ticket ticket) =>
      _repository.startWork(ticket);
}

class FinishTaskUsecase {
  const FinishTaskUsecase(this._repository);
  final TechnicianRepository _repository;

  Future<({Ticket ticket, bool queuedOffline})> call(Ticket ticket) =>
      _repository.finishWork(ticket);
}
