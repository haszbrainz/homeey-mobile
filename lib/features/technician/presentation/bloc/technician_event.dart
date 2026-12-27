part of 'technician_bloc.dart';

@freezed
sealed class TechnicianEvent with _$TechnicianEvent {
  const factory TechnicianEvent.loadTasks() = _LoadTasks;
  const factory TechnicianEvent.offlineModeToggled(bool isOffline) =
      _OfflineModeToggled;
  const factory TechnicianEvent.syncRequested() = _SyncRequested;
  const factory TechnicianEvent.photoCaptured({
    required Ticket ticket,
    required bool isBefore,
    required Uint8List bytes,
  }) = _PhotoCaptured;
  const factory TechnicianEvent.checklistChanged({
    required Ticket ticket,
    required bool atap,
    required bool air,
    required bool listrik,
  }) = _ChecklistChanged;
  const factory TechnicianEvent.materialAdded({
    required Ticket ticket,
    required String itemName,
    required int amount,
  }) = _MaterialAdded;
  const factory TechnicianEvent.startWorkPressed(Ticket ticket) =
      _StartWorkPressed;
  const factory TechnicianEvent.finishWorkPressed(Ticket ticket) =
      _FinishWorkPressed;
  const factory TechnicianEvent.clearFeedback() = _ClearFeedback;
  const factory TechnicianEvent.reset() = _ResetTechnician;
}
