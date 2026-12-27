part of 'technician_bloc.dart';

@freezed
abstract class TechnicianState with _$TechnicianState {
  const TechnicianState._();

  const factory TechnicianState({
    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    @Default(false) bool isOfflineMode,
    @Default([]) List<Ticket> tasks,
    @Default([]) List<OfflineQueueItem> pendingQueue,
    String? errorMessage,
    String? successMessage,
  }) = _TechnicianState;

  bool hasPendingFor(String ticketId) =>
      pendingQueue.any((q) => q.ticketId == ticketId);

  bool hasPendingTransitionFor(String ticketId) => pendingQueue.any(
    (q) =>
        q.ticketId == ticketId &&
        (q.actionType == 'start' || q.actionType == 'finish'),
  );
}
