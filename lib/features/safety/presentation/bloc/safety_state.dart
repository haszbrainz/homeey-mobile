part of 'safety_bloc.dart';

@freezed
abstract class SafetyState with _$SafetyState {
  const factory SafetyState({
    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    @Default([]) List<SafetyReport> myReports,
    SafetyReport? lastCreatedReport,
    String? errorMessage,
    String? successMessage,
  }) = _SafetyState;
}
