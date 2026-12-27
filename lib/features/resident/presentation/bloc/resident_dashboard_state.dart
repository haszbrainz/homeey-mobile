part of 'resident_dashboard_cubit.dart';

@freezed
abstract class ResidentDashboardState with _$ResidentDashboardState {
  const factory ResidentDashboardState({
    @Default(false) bool isLoading,
    ResidentDashboardData? data,
    String? errorMessage,
  }) = _ResidentDashboardState;
}
