part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.checkSession() = _CheckSession;
  const factory AuthEvent.loginSubmitted({
    required String identifier,
    required String password,
  }) = _LoginSubmitted;
  const factory AuthEvent.passwordResetRequested(String email) =
      _PasswordResetRequested;
  const factory AuthEvent.newPasswordSubmitted(String newPassword) =
      _NewPasswordSubmitted;
  const factory AuthEvent.recoveryLinkOpened() = _RecoveryLinkOpened;
  const factory AuthEvent.signedInLinkOpened() = _SignedInLinkOpened;
  const factory AuthEvent.logoutRequested() = _LogoutRequested;
  const factory AuthEvent.privacyUpdated({
    required bool consentSensor,
    required bool consentDeveloperTech,
    required bool consentWa,
  }) = _PrivacyUpdated;
  const factory AuthEvent.whatsappPhoneUpdated(String phoneWa) =
      _WhatsappPhoneUpdated;
  const factory AuthEvent.residentProfileUpdated({
    required String fullName,
    required String residentType,
    required String residentEmail,
    required String phoneWa,
    @Default(false) bool isInitialOnboarding,
  }) = _ResidentProfileUpdated;
  const factory AuthEvent.houseHandoverSubmitted({
    required String newFullName,
    required String newResidentType,
    required String newEmail,
    required String newPhoneWa,
    required String handoverNote,
    String? newPassword,
  }) = _HouseHandoverSubmitted;
  const factory AuthEvent.occupantHistoryRequested() =
      _OccupantHistoryRequested;
  const factory AuthEvent.clearAuthFlows() = _ClearAuthFlows;
  const factory AuthEvent.clearFeedback() = _ClearFeedback;
  const factory AuthEvent.clearError() = _ClearError;
}
