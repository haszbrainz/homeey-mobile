part of 'resident_tickets_bloc.dart';

@freezed
abstract class ResidentTicketsState with _$ResidentTicketsState {
  const factory ResidentTicketsState({
    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    @Default('Aktif') String filter,
    @Default([]) List<Ticket> tickets,
    String? errorMessage,
    String? successMessage,
  }) = _ResidentTicketsState;
}
