import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:homeey_mobile/core/config/env_config.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/features/auth/data/models/unit_occupant_record_model.dart';
import 'package:homeey_mobile/features/auth/data/models/user_profile_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRemoteDataSource {
  Stream<AuthChangeEvent> get onAuthStateChange;
  Future<UserProfileModel?> getCurrentProfile();
  Future<UserProfileModel> login({
    required String identifier,
    required String password,
  });
  Future<void> sendPasswordResetEmail(String email);
  Future<void> updatePassword(String newPassword);
  Future<void> logout();
  Future<UserProfileModel> updatePrivacyConsents({
    required String userId,
    required bool consentSensor,
    required bool consentDeveloperTech,
    required bool consentWa,
  });
  Future<UserProfileModel> updateWhatsappPhone({
    required String userId,
    required String phoneWa,
  });
  Future<UserProfileModel> updateResidentProfile({
    required UserProfileModel currentProfile,
    required String fullName,
    required String residentType,
    required String residentEmail,
    required String phoneWa,
    required bool isInitialOnboarding,
  });
  Future<List<UnitOccupantRecordModel>> getUnitOccupantHistory({
    required UserProfileModel currentProfile,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._client, this._prefsBox);

  final SupabaseClient _client;
  final Box<dynamic> _prefsBox;

  String _profileMetaKey(String userId) => 'resident_meta_$userId';
  String _historyKey(String unitCode) => 'unit_occupant_history_$unitCode';

  @override
  Stream<AuthChangeEvent> get onAuthStateChange =>
      _client.auth.onAuthStateChange.map((e) => e.event);

  void _ensureConfigured() {
    if (!EnvConfig.isSupabaseConfigured) {
      throw const AppFailure(
        'Aplikasi belum terhubung ke server. Silakan hubungi pengelola.',
        code: 'ENV_NOT_CONFIGURED',
      );
    }
  }

  String _normalizeIdentifier(String raw) => raw.trim().toLowerCase();

  String _toAuthEmail(String normalized) => normalized.contains('@')
      ? normalized
      : '$normalized@${HomeeyConstants.authEmailDomain}';

  UserProfileModel _mergeLocalMetaIfNeeded(
    Map<String, dynamic> row,
    UserProfileModel parsed,
  ) {
    if (row.containsKey('is_resident_profile_complete') &&
        row.containsKey('resident_type')) {
      return parsed;
    }
    final raw = _prefsBox.get(_profileMetaKey(parsed.id));
    if (raw is! String || raw.isEmpty) return parsed;
    try {
      final meta = jsonDecode(raw) as Map<String, dynamic>;
      return UserProfileModel(
        id: parsed.id,
        estateId: parsed.estateId,
        username: parsed.username,
        fullName: parsed.fullName,
        role: parsed.role,
        unitCode: parsed.unitCode,
        phoneWa: parsed.phoneWa,
        residentEmail:
            parsed.residentEmail ?? meta['resident_email'] as String?,
        residentType: meta['resident_type'] as String? ?? parsed.residentType,
        isResidentProfileComplete:
            meta['is_resident_profile_complete'] as bool? ??
            parsed.isResidentProfileComplete,
        movedInAt: meta['moved_in_at'] != null
            ? DateTime.tryParse(meta['moved_in_at'].toString())
            : parsed.movedInAt,
        isActive: parsed.isActive,
        consentSensor: parsed.consentSensor,
        consentDeveloperTech: parsed.consentDeveloperTech,
        consentWa: parsed.consentWa,
      );
    } catch (_) {
      return parsed;
    }
  }

  Future<void> _saveLocalMeta({
    required String userId,
    required String residentEmail,
    required String residentType,
    required bool isComplete,
    required DateTime movedInAt,
  }) async {
    await _prefsBox.put(
      _profileMetaKey(userId),
      jsonEncode({
        'resident_email': residentEmail,
        'resident_type': residentType,
        'is_resident_profile_complete': isComplete,
        'moved_in_at': movedInAt.toUtc().toIso8601String(),
      }),
    );
  }

  List<UnitOccupantRecordModel> _readLocalHistory(String unitCode) {
    final raw = _prefsBox.get(_historyKey(unitCode));
    if (raw is! String || raw.isEmpty) return const [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map(
            (e) => UnitOccupantRecordModel.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> _saveLocalHistory(
    String unitCode,
    List<UnitOccupantRecordModel> items,
  ) async {
    await _prefsBox.put(
      _historyKey(unitCode),
      jsonEncode(items.map((e) => e.toJson()).toList()),
    );
  }

  @override
  Future<UserProfileModel?> getCurrentProfile() async {
    if (!EnvConfig.isSupabaseConfigured) return null;
    final user = _client.auth.currentUser;
    if (user == null) return null;

    final row = await _client
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();
    if (row == null) return null;

    final profile = _mergeLocalMetaIfNeeded(
      row,
      UserProfileModel.fromJson(row),
    );
    if (!profile.isActive) {
      await _client.auth.signOut();
      throw const AppFailure(
        'Akun rumah ini sedang nonaktif. Hubungi pengelola untuk bantuan.',
        code: 'ACCOUNT_DISABLED',
      );
    }
    if (!HomeeyConstants.mobileAllowedRoles.contains(profile.role)) {
      await _client.auth.signOut();
      return null;
    }
    return profile;
  }

  @override
  Future<UserProfileModel> login({
    required String identifier,
    required String password,
  }) async {
    _ensureConfigured();
    final norm = _normalizeIdentifier(identifier);
    if (norm.isEmpty || password.isEmpty) {
      throw const AppFailure('Kode akun rumah dan kata sandi wajib diisi.');
    }

    // 1. Pre-check brute-force lockout in server database
    try {
      final checkRes = await _client.rpc<Map<String, dynamic>>(
        'check_or_record_login',
        params: {'p_identifier': norm, 'p_mode': 'check'},
      );
      if (checkRes['locked'] == true) {
        final retry = (checkRes['retry_after_seconds'] as num?)?.toInt() ?? 30;
        throw AppFailure(
          'Terlalu banyak percobaan. Coba lagi dalam $retry detik.',
          code: 'LOCKED:$retry',
        );
      }
    } on AppFailure {
      rethrow;
    } catch (_) {
      // Allow fallback if RPC unavailable during initial migration
    }

    // 2. Authenticate with Supabase Auth
    AuthResponse authRes;
    try {
      authRes = await _client.auth.signInWithPassword(
        email: _toAuthEmail(norm),
        password: password,
      );
    } on AuthException catch (e) {
      if (e.message.toLowerCase().contains('email not confirmed')) {
        throw const AppFailure(
          'Email belum diverifikasi. Cek kotak masuk atau spam lalu ketuk tautan verifikasi.',
          code: 'EMAIL_NOT_CONFIRMED',
        );
      }
      await _recordFailedAttempt(norm);
      throw const AppFailure('Kode akun rumah, email, atau kata sandi salah.');
    }

    final user = authRes.user;
    if (user == null) {
      await _recordFailedAttempt(norm);
      throw const AppFailure('Kode akun rumah, email, atau kata sandi salah.');
    }

    // 3. Load profile
    final row = await _client
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    if (row == null) {
      await _client.auth.signOut();
      throw const AppFailure(
        'Profil akun rumah tidak ditemukan. Hubungi pengelola kawasan.',
      );
    }

    final profile = _mergeLocalMetaIfNeeded(
      row,
      UserProfileModel.fromJson(row),
    );

    if (!profile.isActive) {
      await _writeAudit(
        estateId: profile.estateId,
        actorId: profile.id,
        actorLabel: '${profile.fullName} (${profile.role})',
        action: 'Login ditolak: akun nonaktif (${profile.username})',
      );
      await _client.auth.signOut();
      throw const AppFailure(
        'Akun rumah ini sedang nonaktif. Hubungi pengelola untuk bantuan.',
        code: 'ACCOUNT_DISABLED',
      );
    }

    if (!HomeeyConstants.mobileAllowedRoles.contains(profile.role)) {
      await _writeAudit(
        estateId: profile.estateId,
        actorId: profile.id,
        actorLabel: '${profile.fullName} (${profile.role})',
        action: 'Akses ditolak: login peran web (${profile.role}) di Mobile',
      );
      await _client.auth.signOut();
      throw const AppFailure(
        'Akun pengelola dan developer diakses melalui situs web Homeey.',
        code: 'WRONG_PLATFORM',
      );
    }

    // 4. Clear lockout counter & write audit log
    try {
      await _client.rpc<Map<String, dynamic>>(
        'check_or_record_login',
        params: {'p_identifier': norm, 'p_mode': 'success'},
      );
    } catch (_) {}

    await _writeAudit(
      estateId: profile.estateId,
      actorId: profile.id,
      actorLabel:
          '${profile.fullName.isEmpty ? (profile.unitCode ?? profile.username) : profile.fullName} (${profile.role})',
      action: 'Masuk (Mobile)',
    );

    return profile;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    _ensureConfigured();
    final cleanEmail = email.trim().toLowerCase();
    if (!cleanEmail.contains('@') || !cleanEmail.contains('.')) {
      throw const AppFailure('Masukkan alamat email yang valid.');
    }
    await _client.auth.resetPasswordForEmail(
      cleanEmail,
      redirectTo: HomeeyConstants.resetPasswordRedirectUrl,
    );
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    _ensureConfigured();
    if (newPassword.length < 6) {
      throw const AppFailure('Kata sandi baru minimal 6 karakter.');
    }
    await _client.auth.updateUser(UserAttributes(password: newPassword));
  }

  @override
  Future<UserProfileModel> updateResidentProfile({
    required UserProfileModel currentProfile,
    required String fullName,
    required String residentType,
    required String residentEmail,
    required String phoneWa,
    required bool isInitialOnboarding,
  }) async {
    _ensureConfigured();
    final now = DateTime.now().toUtc();
    final cleanName = fullName.trim();
    final cleanEmail = residentEmail.trim().toLowerCase();
    final movedIn = currentProfile.movedInAt ?? now;

    Map<String, dynamic> updatedRow;
    try {
      updatedRow = await _client
          .from('profiles')
          .update({
            'full_name': cleanName,
            'phone_wa': phoneWa,
            'resident_email': cleanEmail.isEmpty ? null : cleanEmail,
            'resident_type': residentType,
            'is_resident_profile_complete': true,
            'moved_in_at': movedIn.toIso8601String(),
            'updated_at': now.toIso8601String(),
          })
          .eq('id', currentProfile.id)
          .select()
          .single();
    } on PostgrestException {
      updatedRow = await _client
          .from('profiles')
          .update({
            'full_name': cleanName,
            'phone_wa': phoneWa,
            'updated_at': now.toIso8601String(),
          })
          .eq('id', currentProfile.id)
          .select()
          .single();
    }

    await _saveLocalMeta(
      userId: currentProfile.id,
      residentEmail: cleanEmail,
      residentType: residentType,
      isComplete: true,
      movedInAt: movedIn,
    );

    final unitCode = currentProfile.unitCode;
    if (unitCode != null && unitCode.isNotEmpty) {
      await _syncCurrentOccupantRecord(
        estateId: currentProfile.estateId,
        profileId: currentProfile.id,
        unitCode: unitCode,
        occupantName: cleanName,
        residentType: residentType,
        contactEmail: cleanEmail.isEmpty ? '' : cleanEmail,
        contactPhone: phoneWa,
        startedAt: movedIn,
        handoverNote: isInitialOnboarding
            ? 'Pengisian awal akun rumah'
            : 'Penghuni aktif saat ini',
      );
    }

    await _writeAudit(
      estateId: currentProfile.estateId,
      actorId: currentProfile.id,
      actorLabel: '$cleanName (penghuni)',
      action: isInitialOnboarding
          ? 'Aktivasi data penghuni Blok ${unitCode ?? '-'} ($cleanName)'
          : 'Pembaruan data penghuni Blok ${unitCode ?? '-'} ($cleanName)',
    );

    return _mergeLocalMetaIfNeeded(
      updatedRow,
      UserProfileModel.fromJson(updatedRow),
    );
  }

  @override
  Future<List<UnitOccupantRecordModel>> getUnitOccupantHistory({
    required UserProfileModel currentProfile,
  }) async {
    final unitCode = currentProfile.unitCode;
    if (unitCode == null || unitCode.isEmpty) return const [];

    try {
      final rows = await _client
          .from('unit_occupant_history')
          .select()
          .eq('unit_code', unitCode)
          .order('started_at', ascending: false);
      final parsed = (rows as List<dynamic>)
          .map(
            (e) => UnitOccupantRecordModel.fromJson(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList();
      if (parsed.isNotEmpty) {
        await _saveLocalHistory(unitCode, parsed);
        return parsed;
      }
    } catch (_) {
      // Fallback to local cache if table unavailable
    }

    final local = _readLocalHistory(unitCode);
    if (local.isNotEmpty) return local;

    if (!currentProfile.needsResidentOnboarding) {
      return [
        UnitOccupantRecordModel(
          id: 'active-${currentProfile.id}',
          unitCode: unitCode,
          occupantName: currentProfile.fullName,
          residentType: currentProfile.residentType,
          contactEmail: currentProfile.residentEmail,
          contactPhone: currentProfile.phoneWa,
          startedAt: currentProfile.movedInAt ?? DateTime(2025, 11, 20),
          endedAt: null,
          handoverNote: 'Penghuni awal',
        ),
      ];
    }
    return const [];
  }

  Future<void> _syncCurrentOccupantRecord({
    required String estateId,
    required String profileId,
    required String unitCode,
    required String occupantName,
    required String residentType,
    required String contactEmail,
    required String contactPhone,
    required DateTime startedAt,
    required String handoverNote,
  }) async {
    try {
      final openRow = await _client
          .from('unit_occupant_history')
          .select('id')
          .eq('unit_code', unitCode)
          .isFilter('ended_at', null)
          .maybeSingle();

      if (openRow != null) {
        await _client
            .from('unit_occupant_history')
            .update({
              'occupant_name': occupantName,
              'resident_type': residentType,
              'contact_email': contactEmail,
              'contact_phone': contactPhone,
            })
            .eq('id', openRow['id'] as String);
      } else {
        await _client.from('unit_occupant_history').insert({
          'estate_id': estateId,
          'profile_id': profileId,
          'unit_code': unitCode,
          'occupant_name': occupantName,
          'resident_type': residentType,
          'contact_email': contactEmail,
          'contact_phone': contactPhone,
          'started_at': startedAt.toIso8601String(),
          'handover_note': handoverNote,
        });
      }
    } catch (_) {}

    final local = _readLocalHistory(unitCode).toList();
    final idx = local.indexWhere((e) => e.isCurrent);
    final updatedItem = UnitOccupantRecordModel(
      id: idx >= 0
          ? local[idx].id
          : 'local-${startedAt.millisecondsSinceEpoch}',
      unitCode: unitCode,
      occupantName: occupantName,
      residentType: residentType,
      contactEmail: contactEmail,
      contactPhone: contactPhone,
      startedAt: idx >= 0 ? local[idx].startedAt : startedAt,
      endedAt: null,
      handoverNote: idx >= 0 ? local[idx].handoverNote : handoverNote,
    );
    if (idx >= 0) {
      local[idx] = updatedItem;
    } else {
      local.insert(0, updatedItem);
    }
    await _saveLocalHistory(unitCode, local);
  }

  Future<void> _recordFailedAttempt(String norm) async {
    try {
      final res = await _client.rpc<Map<String, dynamic>>(
        'check_or_record_login',
        params: {'p_identifier': norm, 'p_mode': 'fail'},
      );
      if (res['locked'] == true) {
        final retry = (res['retry_after_seconds'] as num?)?.toInt() ?? 30;
        throw AppFailure(
          'Terlalu banyak percobaan. Coba lagi dalam $retry detik.',
          code: 'LOCKED:$retry',
        );
      }
    } on AppFailure {
      rethrow;
    } catch (_) {}
  }

  Future<void> _writeAudit({
    String? estateId,
    String? actorId,
    required String actorLabel,
    required String action,
  }) async {
    try {
      await _client.from('audit_logs').insert({
        'estate_id': estateId,
        'actor_id': actorId,
        'actor_label': actorLabel,
        'action': action,
      });
    } catch (_) {}
  }

  @override
  Future<void> logout() async {
    if (!EnvConfig.isSupabaseConfigured) return;
    final user = _client.auth.currentUser;
    try {
      if (user != null) {
        final row = await _client
            .from('profiles')
            .select('estate_id, full_name, role')
            .eq('id', user.id)
            .maybeSingle()
            .timeout(const Duration(seconds: 2));
        if (row != null) {
          await _writeAudit(
            estateId: row['estate_id'] as String?,
            actorId: user.id,
            actorLabel: '${row['full_name']} (${row['role']})',
            action: 'Keluar (Mobile)',
          ).timeout(const Duration(seconds: 2));
        }
      }
    } catch (_) {
    } finally {
      try {
        await _client.auth.signOut(scope: SignOutScope.local);
      } catch (_) {}
    }
  }

  @override
  Future<UserProfileModel> updatePrivacyConsents({
    required String userId,
    required bool consentSensor,
    required bool consentDeveloperTech,
    required bool consentWa,
  }) async {
    final row = await _client
        .from('profiles')
        .update({
          'consent_sensor': consentSensor,
          'consent_developer_tech': consentDeveloperTech,
          'consent_wa': consentWa,
          'updated_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('id', userId)
        .select()
        .single();
    return _mergeLocalMetaIfNeeded(row, UserProfileModel.fromJson(row));
  }

  @override
  Future<UserProfileModel> updateWhatsappPhone({
    required String userId,
    required String phoneWa,
  }) async {
    final row = await _client
        .from('profiles')
        .update({
          'phone_wa': phoneWa,
          'updated_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('id', userId)
        .select()
        .single();
    return _mergeLocalMetaIfNeeded(row, UserProfileModel.fromJson(row));
  }
}
