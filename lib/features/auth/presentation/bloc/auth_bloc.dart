import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/domain/entities/unit_occupant_record.dart';
import 'package:homeey_mobile/features/auth/domain/entities/user_profile.dart';
import 'package:homeey_mobile/features/auth/domain/usecases/auth_usecases.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required WatchAuthChangesUsecase watchAuthChangesUsecase,
    required GetCurrentProfileUsecase getCurrentProfileUsecase,
    required LoginUsecase loginUsecase,
    required SendPasswordResetEmailUsecase sendPasswordResetEmailUsecase,
    required UpdatePasswordUsecase updatePasswordUsecase,
    required LogoutUsecase logoutUsecase,
    required UpdatePrivacyConsentsUsecase updatePrivacyConsentsUsecase,
    required UpdateWhatsappPhoneUsecase updateWhatsappPhoneUsecase,
    required UpdateResidentProfileUsecase updateResidentProfileUsecase,
    required HandoverHouseUsecase handoverHouseUsecase,
    required GetUnitOccupantHistoryUsecase getUnitOccupantHistoryUsecase,
  }) : _getCurrentProfileUsecase = getCurrentProfileUsecase,
       _loginUsecase = loginUsecase,
       _sendPasswordResetEmailUsecase = sendPasswordResetEmailUsecase,
       _updatePasswordUsecase = updatePasswordUsecase,
       _logoutUsecase = logoutUsecase,
       _updatePrivacyConsentsUsecase = updatePrivacyConsentsUsecase,
       _updateWhatsappPhoneUsecase = updateWhatsappPhoneUsecase,
       _updateResidentProfileUsecase = updateResidentProfileUsecase,
       _handoverHouseUsecase = handoverHouseUsecase,
       _getUnitOccupantHistoryUsecase = getUnitOccupantHistoryUsecase,
       super(const AuthState()) {
    on<_CheckSession>(_onCheckSession);
    on<_LoginSubmitted>(_onLoginSubmitted);
    on<_PasswordResetRequested>(_onPasswordResetRequested);
    on<_NewPasswordSubmitted>(_onNewPasswordSubmitted);
    on<_RecoveryLinkOpened>(_onRecoveryLinkOpened);
    on<_SignedInLinkOpened>(_onSignedInLinkOpened);
    on<_LogoutRequested>(_onLogoutRequested);
    on<_PrivacyUpdated>(_onPrivacyUpdated);
    on<_WhatsappPhoneUpdated>(_onWhatsappPhoneUpdated);
    on<_ResidentProfileUpdated>(_onResidentProfileUpdated);
    on<_HouseHandoverSubmitted>(_onHouseHandoverSubmitted);
    on<_OccupantHistoryRequested>(_onOccupantHistoryRequested);
    on<_ClearAuthFlows>(_onClearAuthFlows);
    on<_ClearFeedback>(_onClearFeedback);
    on<_ClearError>(_onClearError);

    _authSub = watchAuthChangesUsecase().listen((event) {
      if (event == AuthChangeEvent.passwordRecovery) {
        add(const AuthEvent.recoveryLinkOpened());
      } else if (event == AuthChangeEvent.signedIn &&
          state.profile == null &&
          !state.isPasswordRecovery) {
        add(const AuthEvent.signedInLinkOpened());
      }
    });
  }

  final GetCurrentProfileUsecase _getCurrentProfileUsecase;
  final LoginUsecase _loginUsecase;
  final SendPasswordResetEmailUsecase _sendPasswordResetEmailUsecase;
  final UpdatePasswordUsecase _updatePasswordUsecase;
  final LogoutUsecase _logoutUsecase;
  final UpdatePrivacyConsentsUsecase _updatePrivacyConsentsUsecase;
  final UpdateWhatsappPhoneUsecase _updateWhatsappPhoneUsecase;
  final UpdateResidentProfileUsecase _updateResidentProfileUsecase;
  final HandoverHouseUsecase _handoverHouseUsecase;
  final GetUnitOccupantHistoryUsecase _getUnitOccupantHistoryUsecase;
  StreamSubscription<AuthChangeEvent>? _authSub;
  Timer? _lockTimer;

  Future<void> _onCheckSession(
    _CheckSession event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      final profile = await _getCurrentProfileUsecase();
      if (profile != null) {
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            profile: profile,
            errorMessage: null,
          ),
        );
        if (profile.role == 'penghuni') {
          add(const AuthEvent.occupantHistoryRequested());
        }
      } else {
        emit(state.copyWith(status: AuthStatus.unauthenticated, profile: null));
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          profile: null,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onLoginSubmitted(
    _LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    if (state.lockRemainingSeconds > 0) return;
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      final profile = await _loginUsecase(
        identifier: event.identifier,
        password: event.password,
      );
      _lockTimer?.cancel();
      emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          profile: profile,
          errorMessage: null,
          lockRemainingSeconds: 0,
          passwordResetEmailSent: null,
          isPasswordRecovery: false,
          handoverSuccess: false,
        ),
      );
      if (profile.role == 'penghuni') {
        add(const AuthEvent.occupantHistoryRequested());
      }
    } on AppFailure catch (e) {
      var lockSeconds = 0;
      if (e.code != null && e.code!.startsWith('LOCKED:')) {
        lockSeconds = int.tryParse(e.code!.split(':').last) ?? 30;
        _startLockTimer(lockSeconds);
      }
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          errorMessage: e.message,
          lockRemainingSeconds: lockSeconds,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onPasswordResetRequested(
    _PasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        isAuthActionLoading: true,
        errorMessage: null,
        feedbackMessage: null,
      ),
    );
    try {
      await _sendPasswordResetEmailUsecase(event.email);
      emit(
        state.copyWith(
          isAuthActionLoading: false,
          passwordResetEmailSent: event.email.trim().toLowerCase(),
          feedbackMessage: 'Tautan atur ulang kata sandi sudah dikirim.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isAuthActionLoading: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onNewPasswordSubmitted(
    _NewPasswordSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        isAuthActionLoading: true,
        errorMessage: null,
        feedbackMessage: null,
      ),
    );
    try {
      await _updatePasswordUsecase(event.newPassword);
      final profile = await _getCurrentProfileUsecase();
      emit(
        state.copyWith(
          isAuthActionLoading: false,
          isPasswordRecovery: false,
          passwordResetEmailSent: null,
          status: profile != null
              ? AuthStatus.authenticated
              : AuthStatus.unauthenticated,
          profile: profile,
          feedbackMessage: 'Kata sandi baru berhasil disimpan.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isAuthActionLoading: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  void _onRecoveryLinkOpened(
    _RecoveryLinkOpened event,
    Emitter<AuthState> emit,
  ) {
    emit(
      state.copyWith(
        isPasswordRecovery: true,
        errorMessage: null,
        feedbackMessage: null,
      ),
    );
  }

  Future<void> _onSignedInLinkOpened(
    _SignedInLinkOpened event,
    Emitter<AuthState> emit,
  ) async {
    if (state.isPasswordRecovery || state.status == AuthStatus.loading) return;
    add(const AuthEvent.checkSession());
  }

  void _startLockTimer(int seconds) {
    _lockTimer?.cancel();
    var remaining = seconds;
    _lockTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      remaining--;
      if (remaining <= 0) {
        timer.cancel();
        add(const AuthEvent.clearError());
      }
    });
  }

  Future<void> _onLogoutRequested(
    _LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _logoutUsecase();
    emit(const AuthState(status: AuthStatus.unauthenticated, profile: null));
  }

  Future<void> _onPrivacyUpdated(
    _PrivacyUpdated event,
    Emitter<AuthState> emit,
  ) async {
    final current = state.profile;
    if (current == null) return;
    emit(state.copyWith(isUpdatingPrivacy: true, errorMessage: null));
    try {
      final updated = await _updatePrivacyConsentsUsecase(
        userId: current.id,
        consentSensor: event.consentSensor,
        consentDeveloperTech: event.consentDeveloperTech,
        consentWa: event.consentWa,
      );
      emit(state.copyWith(profile: updated, isUpdatingPrivacy: false));
    } catch (e) {
      emit(
        state.copyWith(
          isUpdatingPrivacy: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onWhatsappPhoneUpdated(
    _WhatsappPhoneUpdated event,
    Emitter<AuthState> emit,
  ) async {
    final current = state.profile;
    if (current == null) return;

    final sanitized = WhatsappShareHelper.sanitizePhone(event.phoneWa);
    if (sanitized.length < 10 || sanitized.length > 15) {
      emit(
        state.copyWith(
          errorMessage:
              'Masukkan nomor WhatsApp yang valid (10 sampai 15 angka).',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isUpdatingPhone: true,
        errorMessage: null,
        feedbackMessage: null,
      ),
    );
    try {
      final updated = await _updateWhatsappPhoneUsecase(
        userId: current.id,
        phoneWa: sanitized,
      );
      emit(
        state.copyWith(
          profile: updated,
          isUpdatingPhone: false,
          feedbackMessage: 'Nomor WhatsApp tersimpan (+$sanitized).',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isUpdatingPhone: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onResidentProfileUpdated(
    _ResidentProfileUpdated event,
    Emitter<AuthState> emit,
  ) async {
    final current = state.profile;
    if (current == null) return;

    final sanitized = WhatsappShareHelper.sanitizePhone(event.phoneWa);
    if (sanitized.length < 10 || sanitized.length > 15) {
      emit(
        state.copyWith(
          errorMessage:
              'Masukkan nomor WhatsApp yang valid (10 sampai 15 angka).',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isUpdatingProfile: true,
        errorMessage: null,
        feedbackMessage: null,
      ),
    );
    try {
      final updated = await _updateResidentProfileUsecase(
        currentProfile: current,
        fullName: event.fullName,
        residentType: event.residentType,
        residentEmail: event.residentEmail,
        phoneWa: sanitized,
        isInitialOnboarding: event.isInitialOnboarding,
      );
      final history = await _getUnitOccupantHistoryUsecase(
        currentProfile: updated,
      );
      emit(
        state.copyWith(
          profile: updated,
          occupantHistory: history,
          isUpdatingProfile: false,
          feedbackMessage: event.isInitialOnboarding
              ? 'Data penghuni tersimpan. Selamat datang di Homeey.'
              : 'Data penghuni berhasil diperbarui.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isUpdatingProfile: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onHouseHandoverSubmitted(
    _HouseHandoverSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final current = state.profile;
    if (current == null) return;

    final sanitized = WhatsappShareHelper.sanitizePhone(event.newPhoneWa);
    if (sanitized.length < 10 || sanitized.length > 15) {
      emit(
        state.copyWith(
          errorMessage:
              'Masukkan nomor WhatsApp yang valid (10 sampai 15 angka).',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isUpdatingProfile: true,
        handoverSuccess: false,
        errorMessage: null,
        feedbackMessage: null,
      ),
    );
    try {
      final res = await _handoverHouseUsecase(
        currentProfile: current,
        newFullName: event.newFullName,
        newResidentType: event.newResidentType,
        newEmail: event.newEmail,
        newPhoneWa: sanitized,
        handoverNote: event.handoverNote,
        newPassword: event.newPassword,
      );
      emit(
        state.copyWith(
          profile: res.profile,
          occupantHistory: res.history,
          isUpdatingProfile: false,
          handoverSuccess: true,
          feedbackMessage:
              'Serah terima selesai. Seluruh riwayat Blok ${res.profile.unitCode ?? '-'} tetap utuh.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isUpdatingProfile: false,
          handoverSuccess: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onOccupantHistoryRequested(
    _OccupantHistoryRequested event,
    Emitter<AuthState> emit,
  ) async {
    final current = state.profile;
    if (current == null || current.role != 'penghuni') return;

    emit(state.copyWith(isLoadingHistory: true));
    try {
      final history = await _getUnitOccupantHistoryUsecase(
        currentProfile: current,
      );
      emit(state.copyWith(occupantHistory: history, isLoadingHistory: false));
    } catch (_) {
      emit(state.copyWith(isLoadingHistory: false));
    }
  }

  void _onClearAuthFlows(_ClearAuthFlows event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        errorMessage: null,
        feedbackMessage: null,
        passwordResetEmailSent: null,
        handoverSuccess: false,
      ),
    );
  }

  void _onClearFeedback(_ClearFeedback event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        feedbackMessage: null,
        errorMessage: null,
        handoverSuccess: false,
      ),
    );
  }

  void _onClearError(_ClearError event, Emitter<AuthState> emit) {
    emit(state.copyWith(errorMessage: null, lockRemainingSeconds: 0));
  }

  @override
  Future<void> close() async {
    _lockTimer?.cancel();
    await _authSub?.cancel();
    return super.close();
  }
}
