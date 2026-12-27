import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:homeey_mobile/core/config/env_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class WhatsappSendResult {
  const WhatsappSendResult({
    required this.ok,
    required this.status,
    required this.message,
  });

  final bool ok;

  /// 'sent' | 'mocked' | 'skipped_consent' | 'unsupported' | 'unreachable' | 'failed'
  final String status;
  final String message;
}

/// Dio client calling Next.js Server API `POST /api/whatsapp/notify`.
/// - `notifyInBackground` is fire-and-forget so ticket/SOS flows never hang.
/// - `sendRecapToSelf` awaits the server response so the user immediately sees
///   whether the recap was sent straight to their WhatsApp without opening Chrome.
class WhatsappApiClient {
  WhatsappApiClient(this._dio, this._supabase);

  final Dio _dio;
  final SupabaseClient _supabase;

  void notifyInBackground({required String event, required String entityId}) {
    unawaited(notify(event: event, entityId: entityId));
  }

  Future<void> notify({required String event, required String entityId}) async {
    final baseUrl = EnvConfig.webApiBaseUrl.trim();
    if (baseUrl.isEmpty) return;

    final token = _supabase.auth.currentSession?.accessToken;
    if (token == null || token.isEmpty) return;

    try {
      await _dio
          .post<Map<String, dynamic>>(
            '$baseUrl/api/whatsapp/notify',
            data: {'event': event, 'entity_id': entityId},
            options: Options(
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
              sendTimeout: const Duration(seconds: 3),
              receiveTimeout: const Duration(seconds: 4),
            ),
          )
          .timeout(const Duration(seconds: 4));
    } catch (e) {
      debugPrint('[WhatsappApiClient] Best-effort notify skipped ($event): $e');
    }
  }

  Future<WhatsappSendResult> sendRecapToSelf({
    required String event,
    required String message,
    String? entityId,
  }) async {
    final baseUrl = EnvConfig.webApiBaseUrl.trim();
    if (baseUrl.isEmpty) {
      return const WhatsappSendResult(
        ok: false,
        status: 'unreachable',
        message: 'Alamat server pengirim WhatsApp belum diatur.',
      );
    }

    final token = _supabase.auth.currentSession?.accessToken;
    if (token == null || token.isEmpty) {
      return const WhatsappSendResult(
        ok: false,
        status: 'failed',
        message: 'Sesi masuk Anda berakhir. Silakan masuk ulang.',
      );
    }

    try {
      final response = await _dio
          .post<Map<String, dynamic>>(
            '$baseUrl/api/whatsapp/notify',
            data: {
              'event': event,
              'message': message,
              if (entityId != null && entityId.isNotEmpty)
                'entity_id': entityId,
            },
            options: Options(
              headers: {
                'Authorization': 'Bearer $token',
                'Content-Type': 'application/json',
              },
              sendTimeout: const Duration(seconds: 5),
              receiveTimeout: const Duration(seconds: 8),
              validateStatus: (code) => code != null && code < 500,
            ),
          )
          .timeout(const Duration(seconds: 9));

      final data = response.data ?? const <String, dynamic>{};
      final status = (data['status'] as String? ?? '').toLowerCase();

      if (response.statusCode == 200 && data['ok'] == true) {
        if (status == 'sent') {
          return const WhatsappSendResult(
            ok: true,
            status: 'sent',
            message: 'Rekap berhasil dikirim ke WhatsApp Anda.',
          );
        }
        if (status == 'mocked') {
          return const WhatsappSendResult(
            ok: true,
            status: 'mocked',
            message:
                'Rekap tercatat (mode simulasi). Aktifkan Fonnte/Meta di server Web agar masuk ke WA asli.',
          );
        }
        if (status == 'skipped_consent') {
          return const WhatsappSendResult(
            ok: false,
            status: 'skipped_consent',
            message: 'Aktifkan dulu "Kabar lewat WhatsApp" di menu Profil.',
          );
        }
        if (status == 'skipped_no_recipient') {
          return const WhatsappSendResult(
            ok: false,
            status: 'failed',
            message: 'Nomor WhatsApp Anda belum tersimpan di Profil.',
          );
        }
        return WhatsappSendResult(
          ok: false,
          status: status.isEmpty ? 'failed' : status,
          message:
              'Pengiriman WhatsApp gagal. Periksa token provider di server Web.',
        );
      }

      if (response.statusCode == 400) {
        return const WhatsappSendResult(
          ok: false,
          status: 'unsupported',
          message:
              'Server Web belum mendukung kirim rekap langsung. Perbarui API WhatsApp di sisi Website.',
        );
      }

      return WhatsappSendResult(
        ok: false,
        status: 'failed',
        message:
            (data['error'] as String?) ??
            'Gagal mengirim rekap ke WhatsApp. Coba lagi nanti.',
      );
    } on DioException catch (e) {
      debugPrint('[WhatsappApiClient] sendRecapToSelf failed: $e');
      return const WhatsappSendResult(
        ok: false,
        status: 'unreachable',
        message:
            'Server pengirim WhatsApp belum aktif. Pastikan Website Homeey sedang berjalan.',
      );
    } on TimeoutException {
      return const WhatsappSendResult(
        ok: false,
        status: 'unreachable',
        message:
            'Server pengirim WhatsApp tidak merespons. Pastikan Website Homeey sedang berjalan.',
      );
    } catch (e) {
      debugPrint('[WhatsappApiClient] unexpected sendRecapToSelf error: $e');
      return const WhatsappSendResult(
        ok: false,
        status: 'failed',
        message: 'Terjadi kendala saat mengirim ke WhatsApp.',
      );
    }
  }
}
