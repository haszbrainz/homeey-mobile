import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/resident/domain/usecases/resident_usecases.dart';

part 'resident_tickets_bloc.freezed.dart';
part 'resident_tickets_event.dart';
part 'resident_tickets_state.dart';

class ResidentTicketsBloc
    extends Bloc<ResidentTicketsEvent, ResidentTicketsState> {
  ResidentTicketsBloc({
    required GetResidentTicketsUsecase getTicketsUsecase,
    required ConfirmTicketUsecase confirmTicketUsecase,
    required ReopenTicketUsecase reopenTicketUsecase,
  }) : _getTicketsUsecase = getTicketsUsecase,
       _confirmTicketUsecase = confirmTicketUsecase,
       _reopenTicketUsecase = reopenTicketUsecase,
       super(const ResidentTicketsState()) {
    on<_LoadRequested>(_onLoad);
    on<_FilterChanged>(_onFilterChanged);
    on<_ConfirmRequested>(_onConfirm);
    on<_ReopenRequested>(_onReopen);
    on<_TicketCreated>(_onTicketCreated);
    on<_ClearFeedback>(_onClearFeedback);
    on<_ResetTickets>(_onReset);
  }

  final GetResidentTicketsUsecase _getTicketsUsecase;
  final ConfirmTicketUsecase _confirmTicketUsecase;
  final ReopenTicketUsecase _reopenTicketUsecase;

  Future<void> _onLoad(
    _LoadRequested event,
    Emitter<ResidentTicketsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final list = await _getTicketsUsecase();
      emit(state.copyWith(isLoading: false, tickets: list));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  void _onFilterChanged(
    _FilterChanged event,
    Emitter<ResidentTicketsState> emit,
  ) {
    emit(state.copyWith(filter: event.filter));
  }

  Future<void> _onConfirm(
    _ConfirmRequested event,
    Emitter<ResidentTicketsState> emit,
  ) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    try {
      final updated = await _confirmTicketUsecase(event.ticketId);
      final next = state.tickets
          .map((t) => t.id == updated.id ? updated : t)
          .toList();
      emit(
        state.copyWith(
          isSubmitting: false,
          tickets: next,
          successMessage: 'Terima kasih, laporan selesai ditangani.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onReopen(
    _ReopenRequested event,
    Emitter<ResidentTicketsState> emit,
  ) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    try {
      final updated = await _reopenTicketUsecase(event.ticketId);
      final next = state.tickets
          .map((t) => t.id == updated.id ? updated : t)
          .toList();
      emit(
        state.copyWith(
          isSubmitting: false,
          tickets: next,
          successMessage:
              'Laporan dikirim kembali ke teknisi untuk dicek ulang.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  void _onTicketCreated(
    _TicketCreated event,
    Emitter<ResidentTicketsState> emit,
  ) {
    final next = [
      event.ticket,
      ...state.tickets.where((t) => t.id != event.ticket.id),
    ];
    emit(
      state.copyWith(
        tickets: next,
        successMessage:
            'Laporan terkirim. Pengelola akan menanggapi maksimal 24 jam.',
      ),
    );
  }

  void _onClearFeedback(
    _ClearFeedback event,
    Emitter<ResidentTicketsState> emit,
  ) {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  void _onReset(_ResetTickets event, Emitter<ResidentTicketsState> emit) {
    emit(const ResidentTicketsState());
  }
}
