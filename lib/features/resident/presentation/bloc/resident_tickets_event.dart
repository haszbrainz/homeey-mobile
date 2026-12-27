part of 'resident_tickets_bloc.dart';

@freezed
sealed class ResidentTicketsEvent with _$ResidentTicketsEvent {
  const factory ResidentTicketsEvent.loadRequested() = _LoadRequested;
  const factory ResidentTicketsEvent.filterChanged(String filter) =
      _FilterChanged;
  const factory ResidentTicketsEvent.confirmRequested(String ticketId) =
      _ConfirmRequested;
  const factory ResidentTicketsEvent.reopenRequested(String ticketId) =
      _ReopenRequested;
  const factory ResidentTicketsEvent.ticketCreated(Ticket ticket) =
      _TicketCreated;
  const factory ResidentTicketsEvent.clearFeedback() = _ClearFeedback;
  const factory ResidentTicketsEvent.reset() = _ResetTickets;
}
