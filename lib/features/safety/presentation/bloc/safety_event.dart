part of 'safety_bloc.dart';

@freezed
sealed class SafetyEvent with _$SafetyEvent {
  const factory SafetyEvent.loadMyReports() = _LoadMyReports;
  const factory SafetyEvent.sosSubmitted({
    required String reportType,
    required String note,
  }) = _SosSubmitted;
  const factory SafetyEvent.observationSubmitted({
    required String reportType,
    required String targetLocation,
    required String description,
    required bool isAnonymous,
  }) = _ObservationSubmitted;
  const factory SafetyEvent.clearFeedback() = _ClearFeedback;
  const factory SafetyEvent.reset() = _ResetSafety;
}
