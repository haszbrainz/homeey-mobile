part of 'security_bloc.dart';

@freezed
abstract class SecurityState with _$SecurityState {
  const SecurityState._();

  const factory SecurityState({
    @Default(false) bool isLoading,
    @Default(false) bool isSubmitting,
    @Default([]) List<SafetyReport> reports,
    String? errorMessage,
    String? successMessage,
  }) = _SecurityState;

  int get activeSosCount =>
      reports.where((r) => r.isSos && !r.isResolved).length;

  int get activeObservationCount =>
      reports.where((r) => !r.isSos && !r.isResolved).length;

  String get avgSosResponseMinutesLabel {
    final responded = reports.where((r) => r.isSos && r.respondedAt != null);
    if (responded.isEmpty) return 'Belum ada';
    final totalMin = responded.fold<double>(
      0,
      (sum, r) => sum + r.respondedAt!.difference(r.createdAt).inSeconds / 60.0,
    );
    return '${(totalMin / responded.length).round()} mnt';
  }
}
