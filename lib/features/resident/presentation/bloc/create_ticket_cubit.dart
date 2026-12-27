import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/resident/domain/usecases/resident_usecases.dart';

part 'create_ticket_cubit.freezed.dart';
part 'create_ticket_state.dart';

class CreateTicketCubit extends Cubit<CreateTicketState> {
  CreateTicketCubit(this._createTicketUsecase)
    : super(const CreateTicketState());

  final CreateTicketUsecase _createTicketUsecase;

  void selectCategory(String category) =>
      emit(state.copyWith(category: category, errorMessage: null));

  void setLocation(String location) => emit(state.copyWith(location: location));

  void setDescription(String description) =>
      emit(state.copyWith(description: description, errorMessage: null));

  void setPhoto(Uint8List? bytes, {String? ext}) =>
      emit(state.copyWith(photoBytes: bytes, photoExtension: ext));

  void nextStep() {
    if (state.step == 1 && !state.isStep1Valid) return;
    if (state.step < 3) emit(state.copyWith(step: state.step + 1));
  }

  void prevStep() {
    if (state.step > 1) emit(state.copyWith(step: state.step - 1));
  }

  Future<void> submit() async {
    if (!state.isStep1Valid || state.isSubmitting) return;
    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      final ticket = await _createTicketUsecase(
        category: state.category!,
        location: state.location,
        description: state.description,
        photoBytes: state.photoBytes,
        photoExtension: state.photoExtension,
      );
      emit(state.copyWith(isSubmitting: false, createdTicket: ticket));
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }
}
