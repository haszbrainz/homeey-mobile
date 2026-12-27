import 'dart:typed_data';

import 'package:homeey_mobile/core/network/whatsapp_api_client.dart';
import 'package:homeey_mobile/features/resident/data/models/ticket_model.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

abstract class ResidentRemoteDataSource {
  Future<ResidentDashboardData> getDashboard({
    required String estateId,
    required String unitCode,
  });

  Future<List<TicketModel>> getUnitTickets();

  Future<TicketModel> createTicket({
    required String category,
    required String location,
    required String description,
    Uint8List? photoBytes,
    String? photoExtension,
  });

  Future<TicketModel> transitionTicket({
    required String ticketId,
    required String action,
  });

  Future<List<bool>> toggleMaintenanceChecklist({
    required String estateId,
    required String unitCode,
    required int itemIndex,
    required bool isChecked,
  });
}

class ResidentRemoteDataSourceImpl implements ResidentRemoteDataSource {
  const ResidentRemoteDataSourceImpl(this._client, this._whatsappClient);

  final SupabaseClient _client;
  final WhatsappApiClient _whatsappClient;

  @override
  Future<ResidentDashboardData> getDashboard({
    required String estateId,
    required String unitCode,
  }) async {
    final raporJson = await _client.rpc<Map<String, dynamic>>(
      'calc_rapor_rumah',
      params: {'p_unit_code': unitCode},
    );
    final areas =
        raporJson['areas'] as Map<String, dynamic>? ??
        const <String, dynamic>{};
    final rapor = RaporRumah(
      unitCode: raporJson['unit_code'] as String? ?? unitCode,
      total: (raporJson['total'] as num?)?.toInt() ?? 100,
      band: raporJson['band'] as String? ?? 'Baik',
      atap: (areas['atap'] as num?)?.toInt() ?? 100,
      dinding: (areas['dinding'] as num?)?.toInt() ?? 100,
      air: (areas['air'] as num?)?.toInt() ?? 100,
      listrik: (areas['listrik'] as num?)?.toInt() ?? 100,
    );

    final unitRow = await _client
        .from('units')
        .select('unit_code, handover_date, warranty_end_date')
        .eq('estate_id', estateId)
        .eq('unit_code', unitCode)
        .maybeSingle();

    final estateRow = await _client
        .from('estates')
        .select('next_inspection_date, manager_phone')
        .eq('id', estateId)
        .maybeSingle();

    final unitInfo = UnitInfo(
      unitCode: unitCode,
      handoverDate:
          DateTime.tryParse(unitRow?['handover_date'] as String? ?? '') ??
          DateTime(2025, 11, 20),
      warrantyEndDate:
          DateTime.tryParse(unitRow?['warranty_end_date'] as String? ?? '') ??
          DateTime(2027, 11, 24),
      nextInspectionDate:
          DateTime.tryParse(
            estateRow?['next_inspection_date'] as String? ?? '',
          ) ??
          DateTime(2026, 12, 10),
      managerPhone: estateRow?['manager_phone'] as String? ?? '6281200000001',
    );

    final annRows = await _client
        .from('announcements')
        .select('id, icon, title, schedule_label')
        .eq('estate_id', estateId)
        .order('created_at', ascending: true);

    final announcements = annRows
        .map(
          (row) => EstateAnnouncement(
            id: row['id'] as String,
            icon: row['icon'] as String? ?? 'mega',
            title: row['title'] as String? ?? '',
            scheduleLabel: row['schedule_label'] as String? ?? '',
          ),
        )
        .toList();

    final chkRows = await _client
        .from('maintenance_checklists')
        .select('item_index, is_checked')
        .eq('estate_id', estateId)
        .eq('unit_code', unitCode);

    final checklist = List<bool>.filled(4, false);
    for (final row in chkRows) {
      final idx = (row['item_index'] as num?)?.toInt();
      if (idx != null && idx >= 0 && idx < 4) {
        checklist[idx] = row['is_checked'] as bool? ?? false;
      }
    }

    final tickets = await getUnitTickets();
    final activeCount = tickets.where((t) => !t.isCompleted).length;
    final doneCount = tickets.where((t) => t.isCompleted).length;

    return ResidentDashboardData(
      rapor: rapor,
      unitInfo: unitInfo,
      announcements: announcements,
      maintenanceChecklist: checklist,
      activeTicketCount: activeCount,
      completedTicketCount: doneCount,
    );
  }

  @override
  Future<List<TicketModel>> getUnitTickets() async {
    final rows = await _client
        .from('tickets')
        .select('*, ticket_logs(*), ticket_materials(*)')
        .order('created_at', ascending: false);
    return rows.map(TicketModel.fromJson).toList();
  }

  @override
  Future<TicketModel> createTicket({
    required String category,
    required String location,
    required String description,
    Uint8List? photoBytes,
    String? photoExtension,
  }) async {
    String? photoUrl;
    if (photoBytes != null && photoBytes.isNotEmpty) {
      final uid = _client.auth.currentUser?.id ?? 'anon';
      final rawExt = (photoExtension ?? 'jpg').toLowerCase().replaceAll(
        '.',
        '',
      );
      final ext = switch (rawExt) {
        'png' => 'png',
        'webp' => 'webp',
        'jpeg' || 'jpg' => 'jpg',
        _ => 'jpg',
      };
      final mime = switch (ext) {
        'png' => 'image/png',
        'webp' => 'image/webp',
        _ => 'image/jpeg',
      };
      final path = 'reports/$uid/${const Uuid().v4()}.$ext';
      await _client.storage
          .from('ticket-photos')
          .uploadBinary(
            path,
            photoBytes,
            fileOptions: FileOptions(contentType: mime, upsert: true),
          );
      photoUrl = _client.storage.from('ticket-photos').getPublicUrl(path);
    }

    final created = await _client.rpc<Map<String, dynamic>>(
      'create_ticket',
      params: {
        'p_category': category,
        'p_location': location,
        'p_description': description.trim(),
        'p_photo_url': photoUrl,
      },
    );

    final id = created['id'] as String;
    // Non-blocking WhatsApp notification (runs in background)
    _whatsappClient.notifyInBackground(event: 'ticket_created', entityId: id);

    final fullRow = await _client
        .from('tickets')
        .select('*, ticket_logs(*), ticket_materials(*)')
        .eq('id', id)
        .single();
    return TicketModel.fromJson(fullRow);
  }

  @override
  Future<TicketModel> transitionTicket({
    required String ticketId,
    required String action,
  }) async {
    await _client.rpc<Map<String, dynamic>>(
      'transition_ticket',
      params: {'p_ticket_id': ticketId, 'p_action': action},
    );

    final eventName = action == 'confirm'
        ? 'ticket_confirmed'
        : 'ticket_reopened';
    _whatsappClient.notifyInBackground(event: eventName, entityId: ticketId);

    final fullRow = await _client
        .from('tickets')
        .select('*, ticket_logs(*), ticket_materials(*)')
        .eq('id', ticketId)
        .single();
    return TicketModel.fromJson(fullRow);
  }

  @override
  Future<List<bool>> toggleMaintenanceChecklist({
    required String estateId,
    required String unitCode,
    required int itemIndex,
    required bool isChecked,
  }) async {
    await _client.from('maintenance_checklists').upsert({
      'estate_id': estateId,
      'unit_code': unitCode,
      'item_index': itemIndex,
      'is_checked': isChecked,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }, onConflict: 'estate_id,unit_code,item_index');

    final rows = await _client
        .from('maintenance_checklists')
        .select('item_index, is_checked')
        .eq('estate_id', estateId)
        .eq('unit_code', unitCode);

    final list = List<bool>.filled(4, false);
    for (final row in rows) {
      final idx = (row['item_index'] as num?)?.toInt();
      if (idx != null && idx >= 0 && idx < 4) {
        list[idx] = row['is_checked'] as bool? ?? false;
      }
    }
    return list;
  }
}
