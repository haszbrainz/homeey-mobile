import 'dart:async';

import 'package:homeey_mobile/core/network/whatsapp_api_client.dart';
import 'package:homeey_mobile/features/safety/data/models/safety_report_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class SafetyRemoteDataSource {
  Future<List<SafetyReportModel>> getMySafetyReports();
  Future<List<SafetyReportModel>> getSecurityReports();
  Future<SafetyReportModel> sendSos({
    required String reportType,
    required String note,
  });
  Future<SafetyReportModel> sendObservation({
    required String reportType,
    required String targetLocation,
    required String description,
    required bool isAnonymous,
  });
  Future<SafetyReportModel> advanceSafetyReport(String reportId);
  Stream<SafetyReportModel> watchSecurityEvents();
}

class SafetyRemoteDataSourceImpl implements SafetyRemoteDataSource {
  const SafetyRemoteDataSourceImpl(this._client, this._whatsappClient);

  final SupabaseClient _client;
  final WhatsappApiClient _whatsappClient;

  @override
  Future<List<SafetyReportModel>> getMySafetyReports() async {
    final rows = await _client
        .from('safety_reports')
        .select('*, safety_logs(*)')
        .order('created_at', ascending: false);
    return rows.map(SafetyReportModel.fromJson).toList();
  }

  @override
  Future<List<SafetyReportModel>> getSecurityReports() async {
    final rows = await _client
        .from('v_safety_reports_safe')
        .select('*')
        .order('created_at', ascending: false);
    final list = rows.map(SafetyReportModel.fromJson).toList();
    list.sort((a, b) {
      final doneCmp = (a.isResolved ? 1 : 0).compareTo(b.isResolved ? 1 : 0);
      if (doneCmp != 0) return doneCmp;
      final kindCmp = (a.isSos ? 0 : 1).compareTo(b.isSos ? 0 : 1);
      if (kindCmp != 0) return kindCmp;
      return b.createdAt.compareTo(a.createdAt);
    });
    return list;
  }

  @override
  Future<SafetyReportModel> sendSos({
    required String reportType,
    required String note,
  }) async {
    final res = await _client.rpc<Map<String, dynamic>>(
      'create_sos_report',
      params: {'p_report_type': reportType, 'p_note': note.trim()},
    );
    final id = res['id'] as String;
    _whatsappClient.notifyInBackground(event: 'sos_alert', entityId: id);
    final row = await _client
        .from('safety_reports')
        .select('*, safety_logs(*)')
        .eq('id', id)
        .single();
    return SafetyReportModel.fromJson(row);
  }

  @override
  Future<SafetyReportModel> sendObservation({
    required String reportType,
    required String targetLocation,
    required String description,
    required bool isAnonymous,
  }) async {
    final res = await _client.rpc<Map<String, dynamic>>(
      'create_observation_report',
      params: {
        'p_report_type': reportType,
        'p_target_location': targetLocation,
        'p_description': description.trim(),
        'p_is_anonymous': isAnonymous,
      },
    );
    final id = res['id'] as String;
    final row = await _client
        .from('safety_reports')
        .select('*, safety_logs(*)')
        .eq('id', id)
        .single();
    return SafetyReportModel.fromJson(row);
  }

  @override
  Future<SafetyReportModel> advanceSafetyReport(String reportId) async {
    await _client.rpc<Map<String, dynamic>>(
      'advance_safety_report',
      params: {'p_report_id': reportId},
    );
    final row = await _client
        .from('v_safety_reports_safe')
        .select('*')
        .eq('id', reportId)
        .single();
    return SafetyReportModel.fromJson(row);
  }

  @override
  Stream<SafetyReportModel> watchSecurityEvents() {
    final controller = StreamController<SafetyReportModel>.broadcast();
    final channel = _client.channel(
      'security_safety_events_${DateTime.now().millisecondsSinceEpoch}',
    );

    channel
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'safety_events',
          callback: (payload) {
            final record = payload.newRecord;
            if (record.isNotEmpty) {
              controller.add(SafetyReportModel.fromJson(record));
            }
          },
        )
        .subscribe();

    controller.onCancel = () async {
      await _client.removeChannel(channel);
      await controller.close();
    };

    return controller.stream;
  }
}
