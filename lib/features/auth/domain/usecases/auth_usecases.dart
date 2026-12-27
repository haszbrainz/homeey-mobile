import 'package:homeey_mobile/features/auth/domain/entities/unit_occupant_record.dart';
import 'package:homeey_mobile/features/auth/domain/entities/user_profile.dart';
import 'package:homeey_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class WatchAuthChangesUsecase {
  const WatchAuthChangesUsecase(this._repository);

  final AuthRepository _repository;

  Stream<AuthChangeEvent> call() => _repository.onAuthStateChange;
}

class LoginUsecase {
  const LoginUsecase(this._repository);

  final AuthRepository _repository;

  Future<UserProfile> call({
    required String identifier,
    required String password,
  }) => _repository.login(identifier: identifier, password: password);
}

class SendPasswordResetEmailUsecase {
  const SendPasswordResetEmailUsecase(this._repository);

  final AuthRepository _repository;

  Future<void> call(String email) => _repository.sendPasswordResetEmail(email);
}

class UpdatePasswordUsecase {
  const UpdatePasswordUsecase(this._repository);

  final AuthRepository _repository;

  Future<void> call(String newPassword) =>
      _repository.updatePassword(newPassword);
}

class LogoutUsecase {
  const LogoutUsecase(this._repository);

  final AuthRepository _repository;

  Future<void> call() => _repository.logout();
}

class GetCurrentProfileUsecase {
  const GetCurrentProfileUsecase(this._repository);

  final AuthRepository _repository;

  Future<UserProfile?> call() => _repository.getCurrentProfile();
}

class UpdatePrivacyConsentsUsecase {
  const UpdatePrivacyConsentsUsecase(this._repository);

  final AuthRepository _repository;

  Future<UserProfile> call({
    required String userId,
    required bool consentSensor,
    required bool consentDeveloperTech,
    required bool consentWa,
  }) => _repository.updatePrivacyConsents(
    userId: userId,
    consentSensor: consentSensor,
    consentDeveloperTech: consentDeveloperTech,
    consentWa: consentWa,
  );
}

class UpdateWhatsappPhoneUsecase {
  const UpdateWhatsappPhoneUsecase(this._repository);

  final AuthRepository _repository;

  Future<UserProfile> call({required String userId, required String phoneWa}) =>
      _repository.updateWhatsappPhone(userId: userId, phoneWa: phoneWa);
}

class UpdateResidentProfileUsecase {
  const UpdateResidentProfileUsecase(this._repository);

  final AuthRepository _repository;

  Future<UserProfile> call({
    required UserProfile currentProfile,
    required String fullName,
    required String residentType,
    required String residentEmail,
    required String phoneWa,
    required bool isInitialOnboarding,
  }) => _repository.updateResidentProfile(
    currentProfile: currentProfile,
    fullName: fullName,
    residentType: residentType,
    residentEmail: residentEmail,
    phoneWa: phoneWa,
    isInitialOnboarding: isInitialOnboarding,
  );
}

class HandoverHouseUsecase {
  const HandoverHouseUsecase(this._repository);

  final AuthRepository _repository;

  Future<({UserProfile profile, List<UnitOccupantRecord> history})> call({
    required UserProfile currentProfile,
    required String newFullName,
    required String newResidentType,
    required String newEmail,
    required String newPhoneWa,
    required String handoverNote,
    String? newPassword,
  }) => _repository.handoverHouse(
    currentProfile: currentProfile,
    newFullName: newFullName,
    newResidentType: newResidentType,
    newEmail: newEmail,
    newPhoneWa: newPhoneWa,
    handoverNote: handoverNote,
    newPassword: newPassword,
  );
}

class GetUnitOccupantHistoryUsecase {
  const GetUnitOccupantHistoryUsecase(this._repository);

  final AuthRepository _repository;

  Future<List<UnitOccupantRecord>> call({
    required UserProfile currentProfile,
  }) => _repository.getUnitOccupantHistory(currentProfile: currentProfile);
}
