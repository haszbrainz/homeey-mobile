part of 'security_bloc.dart';

@freezed
sealed class SecurityEvent with _$SecurityEvent {
  const factory SecurityEvent.started() = _SecurityStarted;
  const factory SecurityEvent.refreshRequested() = _SecurityRefreshRequested;
  const factory SecurityEvent.realtimeEventReceived(SafetyReport report) =
      _RealtimeEventReceived;
  const factory SecurityEvent.advancePressed(String reportId) = _AdvancePressed;
  const factory SecurityEvent.clearFeedback() = _SecurityClearFeedback;
  const factory SecurityEvent.reset() = _SecurityReset;
}
