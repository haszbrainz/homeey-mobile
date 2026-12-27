part of 'auth_bloc.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated }

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.initial) AuthStatus status,
    UserProfile? profile,
    @Default(<UnitOccupantRecord>[]) List<UnitOccupantRecord> occupantHistory,
    String? errorMessage,
    String? feedbackMessage,
    String? passwordResetEmailSent,
    @Default(false) bool isPasswordRecovery,
    @Default(0) int lockRemainingSeconds,
    @Default(false) bool isUpdatingPrivacy,
    @Default(false) bool isUpdatingPhone,
    @Default(false) bool isUpdatingProfile,
    @Default(false) bool isLoadingHistory,
    @Default(false) bool isAuthActionLoading,
    @Default(false) bool handoverSuccess,
  }) = _AuthState;
}
