import 'package:homeey_mobile/features/auth/domain/entities/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    required super.estateId,
    required super.username,
    required super.fullName,
    required super.role,
    super.unitCode,
    super.phoneWa,
    super.residentEmail,
    super.residentType = 'pemilik',
    super.isResidentProfileComplete = true,
    super.movedInAt,
    required super.isActive,
    required super.consentSensor,
    required super.consentDeveloperTech,
    required super.consentWa,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    final role = json['role'] as String? ?? 'penghuni';
    final fullName = (json['full_name'] as String? ?? '').trim();
    final hasCompleteCol = json.containsKey('is_resident_profile_complete');
    final isComplete = hasCompleteCol
        ? (json['is_resident_profile_complete'] as bool? ?? false)
        : (role != 'penghuni' || fullName.isNotEmpty);

    return UserProfileModel(
      id: json['id'] as String,
      estateId: json['estate_id'] as String,
      username: (json['username'] as String? ?? '').toLowerCase(),
      fullName: fullName,
      role: role,
      unitCode: json['unit_code'] as String?,
      phoneWa: json['phone_wa'] as String?,
      residentEmail: json['resident_email'] as String?,
      residentType: json['resident_type'] as String? ?? 'pemilik',
      isResidentProfileComplete: isComplete,
      movedInAt: json['moved_in_at'] != null
          ? DateTime.tryParse(json['moved_in_at'].toString())
          : null,
      isActive: json['is_active'] as bool? ?? true,
      consentSensor: json['consent_sensor'] as bool? ?? false,
      consentDeveloperTech: json['consent_developer_tech'] as bool? ?? true,
      consentWa: json['consent_wa'] as bool? ?? true,
    );
  }

  factory UserProfileModel.fromEntity(UserProfile entity) => UserProfileModel(
    id: entity.id,
    estateId: entity.estateId,
    username: entity.username,
    fullName: entity.fullName,
    role: entity.role,
    unitCode: entity.unitCode,
    phoneWa: entity.phoneWa,
    residentEmail: entity.residentEmail,
    residentType: entity.residentType,
    isResidentProfileComplete: entity.isResidentProfileComplete,
    movedInAt: entity.movedInAt,
    isActive: entity.isActive,
    consentSensor: entity.consentSensor,
    consentDeveloperTech: entity.consentDeveloperTech,
    consentWa: entity.consentWa,
  );
}
