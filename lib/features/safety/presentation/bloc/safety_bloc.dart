import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/features/safety/domain/entities/safety_report.dart';
import 'package:homeey_mobile/features/safety/domain/usecases/safety_usecases.dart';

part 'safety_bloc.freezed.dart';
part 'safety_event.dart';
part 'safety_state.dart';

class SafetyBloc extends Bloc<SafetyEvent, SafetyState> {
  SafetyBloc({
    required GetMySafetyReportsUsecase getMyReportsUsecase,
    required SendSosUsecase sendSosUsecase,
    required SendObservationUsecase sendObservationUsecase,
  }) : _getMyReports = getMyReportsUsecase,
       _sendSos = sendSosUsecase,
       _sendObservation = sendObservationUsecase,
       super(const SafetyState()) {
    on<_LoadMyReports>(_onLoad);
    on<_SosSubmitted>(_onSendSos);
    on<_ObservationSubmitted>(_onSendObservation);
    on<_ClearFeedback>(_onClearFeedback);
    on<_ResetSafety>(_onReset);
  }

  final GetMySafetyReportsUsecase _getMyReports;
  final SendSosUsecase _sendSos;
  final SendObservationUsecase _sendObservation;

  Future<void> _onLoad(_LoadMyReports event, Emitter<SafetyState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final list = await _getMyReports();
      emit(state.copyWith(isLoading: false, myReports: list));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onSendSos(
    _SosSubmitted event,
    Emitter<SafetyState> emit,
  ) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
        lastCreatedReport: null,
      ),
    );
    try {
      final report = await _sendSos(
        reportType: event.reportType,
        note: event.note,
      );
      emit(
        state.copyWith(
          isSubmitting: false,
          myReports: [report, ...state.myReports],
          lastCreatedReport: report,
          successMessage:
              'Panggilan darurat terkirim ke petugas keamanan dan pengelola.',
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

  Future<void> _onSendObservation(
    _ObservationSubmitted event,
    Emitter<SafetyState> emit,
  ) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
        lastCreatedReport: null,
      ),
    );
    try {
      final report = await _sendObservation(
        reportType: event.reportType,
        targetLocation: event.targetLocation,
        description: event.description,
        isAnonymous: event.isAnonymous,
      );
      emit(
        state.copyWith(
          isSubmitting: false,
          myReports: [report, ...state.myReports],
          lastCreatedReport: report,
          successMessage:
              'Laporan terkirim. Petugas akan segera mengecek lokasi.',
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

  void _onClearFeedback(_ClearFeedback event, Emitter<SafetyState> emit) {
    emit(
      state.copyWith(
        errorMessage: null,
        successMessage: null,
        lastCreatedReport: null,
      ),
    );
  }

  void _onReset(_ResetSafety event, Emitter<SafetyState> emit) {
    emit(const SafetyState());
  }
}
