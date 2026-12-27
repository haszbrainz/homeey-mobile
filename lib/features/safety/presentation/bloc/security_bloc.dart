import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/core/services/local_notification_service.dart';
import 'package:homeey_mobile/features/safety/domain/entities/safety_report.dart';
import 'package:homeey_mobile/features/safety/domain/usecases/safety_usecases.dart';

part 'security_bloc.freezed.dart';
part 'security_event.dart';
part 'security_state.dart';

class SecurityBloc extends Bloc<SecurityEvent, SecurityState> {
  SecurityBloc({
    required GetSecurityReportsUsecase getReportsUsecase,
    required AdvanceSafetyReportUsecase advanceReportUsecase,
    required WatchSecurityEventsUsecase watchEventsUsecase,
    required LocalNotificationService notificationService,
  }) : _getReports = getReportsUsecase,
       _advanceReport = advanceReportUsecase,
       _watchEvents = watchEventsUsecase,
       _notifications = notificationService,
       super(const SecurityState()) {
    on<_SecurityStarted>(_onStarted);
    on<_SecurityRefreshRequested>(_onRefresh);
    on<_RealtimeEventReceived>(_onRealtimeEvent);
    on<_AdvancePressed>(_onAdvance);
    on<_SecurityClearFeedback>(_onClearFeedback);
    on<_SecurityReset>(_onReset);
  }

  final GetSecurityReportsUsecase _getReports;
  final AdvanceSafetyReportUsecase _advanceReport;
  final WatchSecurityEventsUsecase _watchEvents;
  final LocalNotificationService _notifications;
  StreamSubscription<SafetyReport>? _realtimeSub;

  List<SafetyReport> _sortReports(List<SafetyReport> list) {
    final copy = List<SafetyReport>.from(list);
    copy.sort((a, b) {
      final doneCmp = (a.isResolved ? 1 : 0).compareTo(b.isResolved ? 1 : 0);
      if (doneCmp != 0) return doneCmp;
      final kindCmp = (a.isSos ? 0 : 1).compareTo(b.isSos ? 0 : 1);
      if (kindCmp != 0) return kindCmp;
      return b.createdAt.compareTo(a.createdAt);
    });
    return copy;
  }

  Future<void> _onStarted(
    _SecurityStarted event,
    Emitter<SecurityState> emit,
  ) async {
    await _notifications.init();
    await _realtimeSub?.cancel();
    _realtimeSub = _watchEvents().listen(
      (report) => add(SecurityEvent.realtimeEventReceived(report)),
    );
    await _onRefresh(const _SecurityRefreshRequested(), emit);
  }

  Future<void> _onRefresh(
    _SecurityRefreshRequested event,
    Emitter<SecurityState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final list = await _getReports();
      emit(state.copyWith(isLoading: false, reports: _sortReports(list)));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onRealtimeEvent(
    _RealtimeEventReceived event,
    Emitter<SecurityState> emit,
  ) async {
    final incoming = event.report;
    final existed = state.reports.any((r) => r.id == incoming.id);
    if (!existed && incoming.isSos && incoming.stage == 0) {
      await _notifications.showSosAlert(
        reportNumber: incoming.reportNumber,
        reportType: incoming.reportType,
        unitLocation: incoming.targetLocation,
        note: incoming.description,
      );
    }
    final merged = [
      incoming,
      ...state.reports.where((r) => r.id != incoming.id),
    ];
    emit(state.copyWith(reports: _sortReports(merged)));
  }

  Future<void> _onAdvance(
    _AdvancePressed event,
    Emitter<SecurityState> emit,
  ) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );
    try {
      final updated = await _advanceReport(event.reportId);
      final next = state.reports
          .map((r) => r.id == updated.id ? updated : r)
          .toList();
      emit(
        state.copyWith(
          isSubmitting: false,
          reports: _sortReports(next),
          successMessage: 'Status diubah menjadi ${updated.currentStageLabel}.',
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

  void _onClearFeedback(
    _SecurityClearFeedback event,
    Emitter<SecurityState> emit,
  ) {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  Future<void> _onReset(
    _SecurityReset event,
    Emitter<SecurityState> emit,
  ) async {
    await _realtimeSub?.cancel();
    _realtimeSub = null;
    emit(const SecurityState());
  }

  @override
  Future<void> close() async {
    await _realtimeSub?.cancel();
    return super.close();
  }
}
