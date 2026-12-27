import 'dart:typed_data';

import 'package:homeey_mobile/core/network/whatsapp_api_client.dart';
import 'package:homeey_mobile/features/resident/data/models/ticket_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

abstract class TechnicianRemoteDataSource {
  Future<List<TicketModel>> getAssignedTasks();
  Future<TicketModel> uploadPhoto({
    required String ticketId,
    required bool isBefore,
    required Uint8List bytes,
  });
  Future<TicketModel> updateChecklist({
    required String ticketId,
    required bool atap,
    required bool air,
    required bool listrik,
  });
  Future<TicketModel> addMaterial({
    required String ticketId,
    required String itemName,
    required int amount,
    required String idempotencyKey,
  });
  Future<TicketModel> transitionTask({
    required String ticketId,
    required String action,
    required String idempotencyKey,
  });
}

class TechnicianRemoteDataSourceImpl implements TechnicianRemoteDataSource {
  const TechnicianRemoteDataSourceImpl(this._client, this._whatsappClient);

  final SupabaseClient _client;
  final WhatsappApiClient _whatsappClient;

  Future<TicketModel> _fetchOne(String ticketId) async {
    final row = await _client
        .from('tickets')
        .select('*, ticket_logs(*), ticket_materials(*)')
        .eq('id', ticketId)
        .single();
    return TicketModel.fromJson(row);
  }

  @override
  Future<List<TicketModel>> getAssignedTasks() async {
    final rows = await _client
        .from('tickets')
        .select('*, ticket_logs(*), ticket_materials(*)')
        .isFilter('confirmed_at', null)
        .gte('stage', 2)
        .order('created_at', ascending: false);
    return rows.map(TicketModel.fromJson).toList();
  }

  @override
  Future<TicketModel> uploadPhoto({
    required String ticketId,
    required bool isBefore,
    required Uint8List bytes,
  }) async {
    final folder = isBefore ? 'before' : 'after';
    final path = '$folder/$ticketId/${const Uuid().v4()}.jpg';
    await _client.storage
        .from('ticket-photos')
        .uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(
            contentType: 'image/jpeg',
            upsert: true,
          ),
        );
    final url = _client.storage.from('ticket-photos').getPublicUrl(path);
    await _client
        .from('tickets')
        .update({isBefore ? 'photo_before_url' : 'photo_after_url': url})
        .eq('id', ticketId);
    return _fetchOne(ticketId);
  }

  @override
  Future<TicketModel> updateChecklist({
    required String ticketId,
    required bool atap,
    required bool air,
    required bool listrik,
  }) async {
    await _client
        .from('tickets')
        .update({
          'checklist_atap': atap,
          'checklist_air': air,
          'checklist_listrik': listrik,
        })
        .eq('id', ticketId);
    return _fetchOne(ticketId);
  }

  @override
  Future<TicketModel> addMaterial({
    required String ticketId,
    required String itemName,
    required int amount,
    required String idempotencyKey,
  }) async {
    try {
      await _client.from('ticket_materials').insert({
        'ticket_id': ticketId,
        'item_name': itemName.trim(),
        'amount': amount,
        'idempotency_key': idempotencyKey,
      });
    } on PostgrestException catch (e) {
      // Ignore duplicate idempotency_key on retry
      if (e.code != '23505') rethrow;
    }
    return _fetchOne(ticketId);
  }

  @override
  Future<TicketModel> transitionTask({
    required String ticketId,
    required String action,
    required String idempotencyKey,
  }) async {
    await _client.rpc<Map<String, dynamic>>(
      'transition_ticket',
      params: {
        'p_ticket_id': ticketId,
        'p_action': action,
        'p_idempotency_key': idempotencyKey,
      },
    );
    final eventName = action == 'start' ? 'ticket_started' : 'ticket_finished';
    _whatsappClient.notifyInBackground(event: eventName, entityId: ticketId);
    return _fetchOne(ticketId);
  }
}
