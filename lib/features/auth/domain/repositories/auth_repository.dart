import 'package:homeey_mobile/features/auth/domain/entities/unit_occupant_record.dart';
import 'package:homeey_mobile/features/auth/domain/entities/user_profile.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRepository {
  Stream<AuthChangeEvent> get onAuthStateChange;

  Future<UserProfile?> getCurrentProfile();

  Future<UserProfile> login({
    required String identifier,
    required String password,
  });

  Future<void> sendPasswordResetEmail(String email);

  Future<void> updatePassword(String newPassword);

  Future<void> logout();

  Future<UserProfile> updatePrivacyConsents({
    required String userId,
    required bool consentSensor,
    required bool consentDeveloperTech,
    required bool consentWa,
  });

  Future<UserProfile> updateWhatsappPhone({
    required String userId,
    required String phoneWa,
  });

  Future<UserProfile> updateResidentProfile({
    required UserProfile currentProfile,
    required String fullName,
    required String residentType,
    required String residentEmail,
    required String phoneWa,
    required bool isInitialOnboarding,
  });

  Future<({UserProfile profile, List<UnitOccupantRecord> history})>
  handoverHouse({
    required UserProfile currentProfile,
    required String newFullName,
    required String newResidentType,
    required String newEmail,
    required String newPhoneWa,
    required String handoverNote,
    String? newPassword,
  });

  Future<List<UnitOccupantRecord>> getUnitOccupantHistory({
    required UserProfile currentProfile,
  });
}
