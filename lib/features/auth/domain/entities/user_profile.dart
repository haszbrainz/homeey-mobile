import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.id,
    required this.estateId,
    required this.username,
    required this.fullName,
    required this.role,
    this.unitCode,
    this.phoneWa,
    this.residentEmail,
    this.residentType = 'pemilik',
    this.isResidentProfileComplete = true,
    this.movedInAt,
    required this.isActive,
    required this.consentSensor,
    required this.consentDeveloperTech,
    required this.consentWa,
  });

  final String id;
  final String estateId;
  final String username;
  final String fullName;
  final String role;
  final String? unitCode;
  final String? phoneWa;
  final String? residentEmail;
  final String residentType; // 'pemilik' | 'penyewa'
  final bool isResidentProfileComplete;
  final DateTime? movedInAt;
  final bool isActive;
  final bool consentSensor;
  final bool consentDeveloperTech;
  final bool consentWa;

  String get firstName {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return unitCode ?? 'Penghuni';
    return trimmed.split(' ').first;
  }

  String get residentTypeLabel =>
      residentType == 'penyewa' ? 'Penyewa' : 'Pemilik';

  bool get needsResidentOnboarding =>
      role == 'penghuni' &&
      (!isResidentProfileComplete || fullName.trim().isEmpty);

  String get roleLabel => switch (role) {
    'penghuni' => 'Penghuni',
    'teknisi' => 'Teknisi',
    'keamanan' => 'Keamanan',
    'pengelola' => 'Pengelola',
    'developer' => 'Developer',
    'master' => 'Master',
    _ => role,
  };

  UserProfile copyWith({
    String? fullName,
    String? phoneWa,
    String? residentEmail,
    String? residentType,
    bool? isResidentProfileComplete,
    DateTime? movedInAt,
    bool? consentSensor,
    bool? consentDeveloperTech,
    bool? consentWa,
  }) => UserProfile(
    id: id,
    estateId: estateId,
    username: username,
    fullName: fullName ?? this.fullName,
    role: role,
    unitCode: unitCode,
    phoneWa: phoneWa ?? this.phoneWa,
    residentEmail: residentEmail ?? this.residentEmail,
    residentType: residentType ?? this.residentType,
    isResidentProfileComplete:
        isResidentProfileComplete ?? this.isResidentProfileComplete,
    movedInAt: movedInAt ?? this.movedInAt,
    isActive: isActive,
    consentSensor: consentSensor ?? this.consentSensor,
    consentDeveloperTech: consentDeveloperTech ?? this.consentDeveloperTech,
    consentWa: consentWa ?? this.consentWa,
  );

  @override
  List<Object?> get props => [
    id,
    estateId,
    username,
    fullName,
    role,
    unitCode,
    phoneWa,
    residentEmail,
    residentType,
    isResidentProfileComplete,
    movedInAt,
    isActive,
    consentSensor,
    consentDeveloperTech,
    consentWa,
  ];
}
