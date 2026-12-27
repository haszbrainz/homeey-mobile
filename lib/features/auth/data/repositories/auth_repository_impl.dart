import 'package:homeey_mobile/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:homeey_mobile/features/auth/data/models/user_profile_model.dart';
import 'package:homeey_mobile/features/auth/domain/entities/unit_occupant_record.dart';
import 'package:homeey_mobile/features/auth/domain/entities/user_profile.dart';
import 'package:homeey_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Stream<AuthChangeEvent> get onAuthStateChange =>
      _remoteDataSource.onAuthStateChange;

  @override
  Future<UserProfile?> getCurrentProfile() =>
      _remoteDataSource.getCurrentProfile();

  @override
  Future<UserProfile> login({
    required String identifier,
    required String password,
  }) => _remoteDataSource.login(identifier: identifier, password: password);

  @override
  Future<void> sendPasswordResetEmail(String email) =>
      _remoteDataSource.sendPasswordResetEmail(email);

  @override
  Future<void> updatePassword(String newPassword) =>
      _remoteDataSource.updatePassword(newPassword);

  @override
  Future<void> logout() => _remoteDataSource.logout();

  @override
  Future<UserProfile> updatePrivacyConsents({
    required String userId,
    required bool consentSensor,
    required bool consentDeveloperTech,
    required bool consentWa,
  }) => _remoteDataSource.updatePrivacyConsents(
    userId: userId,
    consentSensor: consentSensor,
    consentDeveloperTech: consentDeveloperTech,
    consentWa: consentWa,
  );

  @override
  Future<UserProfile> updateWhatsappPhone({
    required String userId,
    required String phoneWa,
  }) => _remoteDataSource.updateWhatsappPhone(userId: userId, phoneWa: phoneWa);

  @override
  Future<UserProfile> updateResidentProfile({
    required UserProfile currentProfile,
    required String fullName,
    required String residentType,
    required String residentEmail,
    required String phoneWa,
    required bool isInitialOnboarding,
  }) => _remoteDataSource.updateResidentProfile(
    currentProfile: UserProfileModel.fromEntity(currentProfile),
    fullName: fullName,
    residentType: residentType,
    residentEmail: residentEmail,
    phoneWa: phoneWa,
    isInitialOnboarding: isInitialOnboarding,
  );

  @override
  Future<({UserProfile profile, List<UnitOccupantRecord> history})>
  handoverHouse({
    required UserProfile currentProfile,
    required String newFullName,
    required String newResidentType,
    required String newEmail,
    required String newPhoneWa,
    required String handoverNote,
    String? newPassword,
  }) => _remoteDataSource.handoverHouse(
    currentProfile: UserProfileModel.fromEntity(currentProfile),
    newFullName: newFullName,
    newResidentType: newResidentType,
    newEmail: newEmail,
    newPhoneWa: newPhoneWa,
    handoverNote: handoverNote,
    newPassword: newPassword,
  );

  @override
  Future<List<UnitOccupantRecord>> getUnitOccupantHistory({
    required UserProfile currentProfile,
  }) => _remoteDataSource.getUnitOccupantHistory(
    currentProfile: UserProfileModel.fromEntity(currentProfile),
  );
}
