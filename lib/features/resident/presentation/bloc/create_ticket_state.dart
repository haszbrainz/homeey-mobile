part of 'create_ticket_cubit.dart';

@freezed
abstract class CreateTicketState with _$CreateTicketState {
  const CreateTicketState._();

  const factory CreateTicketState({
    @Default(1) int step,
    String? category,
    @Default('Ruang Tamu') String location,
    @Default('') String description,
    Uint8List? photoBytes,
    String? photoExtension,
    @Default(false) bool isSubmitting,
    Ticket? createdTicket,
    String? errorMessage,
  }) = _CreateTicketState;

  bool get isStep1Valid =>
      category != null &&
      description.trim().length >= 5 &&
      description.length <= 200;
}
