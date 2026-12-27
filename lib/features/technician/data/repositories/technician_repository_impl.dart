import 'dart:io';
import 'dart:typed_data';

import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/core/services/connectivity_service.dart';
import 'package:homeey_mobile/features/resident/data/models/ticket_model.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/technician/data/datasources/technician_local_datasource.dart';
import 'package:homeey_mobile/features/technician/data/datasources/technician_remote_datasource.dart';
import 'package:homeey_mobile/features/technician/domain/entities/offline_queue_item.dart';
import 'package:homeey_mobile/features/technician/domain/repositories/technician_repository.dart';
import 'package:uuid/uuid.dart';

class TechnicianRepositoryImpl implements TechnicianRepository {
  TechnicianRepositoryImpl({
    required TechnicianRemoteDataSource remoteDataSource,
    required TechnicianLocalDataSource localDataSource,
    required ConnectivityService connectivityService,
  }) : _remote = remoteDataSource,
       _local = localDataSource,
       _connectivity = connectivityService;

  final TechnicianRemoteDataSource _remote;
  final TechnicianLocalDataSource _local;
  final ConnectivityService _connectivity;
  final Uuid _uuid = const Uuid();

  @override
  bool get isOfflineMode => _local.getOfflineMode();

  @override
  Future<void> setOfflineMode(bool offline) => _local.setOfflineMode(offline);

  @override
  List<OfflineQueueItem> getPendingQueue() => _local.getQueue();

  Future<bool> _shouldRunOffline() async {
    if (_local.getOfflineMode()) return true;
    return !(await _connectivity.hasInternet());
  }

  TicketModel _toModel(Ticket t) => TicketModel(
    id: t.id,
    ticketNumber: t.ticketNumber,
    estateId: t.estateId,
    unitCode: t.unitCode,
    reporterId: t.reporterId,
    technicianId: t.technicianId,
    technicianName: t.technicianName,
    category: t.category,
    area: t.area,
    location: t.location,
    description: t.description,
    severity: t.severity,
    stage: t.stage,
    photoReportUrl: t.photoReportUrl,
    photoBeforeUrl: t.photoBeforeUrl,
    photoAfterUrl: t.photoAfterUrl,
    checklistAtap: t.checklistAtap,
    checklistAir: t.checklistAir,
    checklistListrik: t.checklistListrik,
    totalCost: t.totalCost,
    respondedAt: t.respondedAt,
    finishedAt: t.finishedAt,
    confirmedAt: t.confirmedAt,
    createdAt: t.createdAt,
    logs: t.logs,
    materials: t.materials,
  );

  @override
  Future<List<Ticket>> getAssignedTasks() async {
    if (await _shouldRunOffline()) {
      return _local.getCachedTasks();
    }
    try {
      final remoteTasks = await _remote.getAssignedTasks();
      await _local.saveCachedTasks(remoteTasks);
      return remoteTasks;
    } catch (_) {
      final cached = _local.getCachedTasks();
      if (cached.isNotEmpty) return cached;
      rethrow;
    }
  }

  @override
  Future<Ticket> savePhoto({
    required Ticket ticket,
    required bool isBefore,
    required Uint8List bytes,
  }) async {
    if (!isBefore && ticket.stage < 3) {
      throw const AppFailure(
        'Foto sesudah baru dapat diambil setelah pekerjaan dimulai.',
      );
    }

    if (await _shouldRunOffline()) {
      final key = _uuid.v4();
      final localPath = await _local.persistLocalPhoto(
        bytes,
        '${isBefore ? 'before' : 'after'}_${ticket.ticketNumber}_$key.jpg',
      );
      await _local.enqueue(
        OfflineQueueItem(
          idempotencyKey: key,
          ticketId: ticket.id,
          actionType: isBefore ? 'upload_before' : 'upload_after',
          payload: const {},
          localFilePath: localPath,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      final updated = _toModel(
        isBefore
            ? ticket.copyWith(photoBeforeUrl: localPath)
            : ticket.copyWith(photoAfterUrl: localPath),
      );
      await _local.upsertCachedTask(updated);
      return updated;
    }

    final updated = await _remote.uploadPhoto(
      ticketId: ticket.id,
      isBefore: isBefore,
      bytes: bytes,
    );
    await _local.upsertCachedTask(updated);
    return updated;
  }

  @override
  Future<Ticket> updateChecklist({
    required Ticket ticket,
    required bool atap,
    required bool air,
    required bool listrik,
  }) async {
    if (await _shouldRunOffline()) {
      final key = _uuid.v4();
      await _local.enqueue(
        OfflineQueueItem(
          idempotencyKey: key,
          ticketId: ticket.id,
          actionType: 'update_checklist',
          payload: {'atap': atap, 'air': air, 'listrik': listrik},
          createdAt: DateTime.now().toUtc(),
        ),
      );
      final updated = _toModel(
        ticket.copyWith(
          checklistAtap: atap,
          checklistAir: air,
          checklistListrik: listrik,
        ),
      );
      await _local.upsertCachedTask(updated);
      return updated;
    }

    final updated = await _remote.updateChecklist(
      ticketId: ticket.id,
      atap: atap,
      air: air,
      listrik: listrik,
    );
    await _local.upsertCachedTask(updated);
    return updated;
  }

  @override
  Future<Ticket> addMaterial({
    required Ticket ticket,
    required String itemName,
    required int amount,
  }) async {
    if (itemName.trim().isEmpty || amount <= 0) {
      throw const AppFailure(
        'Nama material/jasa wajib diisi dan nominal harus lebih dari 0.',
      );
    }

    final key = _uuid.v4();
    if (await _shouldRunOffline()) {
      await _local.enqueue(
        OfflineQueueItem(
          idempotencyKey: key,
          ticketId: ticket.id,
          actionType: 'add_material',
          payload: {'item_name': itemName.trim(), 'amount': amount},
          createdAt: DateTime.now().toUtc(),
        ),
      );
      final nextMaterials = [
        ...ticket.materials,
        TicketMaterial(
          id: key,
          ticketId: ticket.id,
          itemName: itemName.trim(),
          amount: amount,
        ),
      ];
      final nextTotal = nextMaterials.fold<int>(0, (sum, m) => sum + m.amount);
      final updated = _toModel(
        ticket.copyWith(materials: nextMaterials, totalCost: nextTotal),
      );
      await _local.upsertCachedTask(updated);
      return updated;
    }

    final updated = await _remote.addMaterial(
      ticketId: ticket.id,
      itemName: itemName,
      amount: amount,
      idempotencyKey: key,
    );
    await _local.upsertCachedTask(updated);
    return updated;
  }

  @override
  Future<({Ticket ticket, bool queuedOffline})> startWork(Ticket ticket) async {
    if (!ticket.hasPhotoBefore) {
      throw const AppFailure(
        'Ambil foto kondisi awal dulu sebelum mulai memperbaiki.',
      );
    }
    final key = _uuid.v4();
    if (await _shouldRunOffline()) {
      await _local.enqueue(
        OfflineQueueItem(
          idempotencyKey: key,
          ticketId: ticket.id,
          actionType: 'start',
          payload: const {},
          createdAt: DateTime.now().toUtc(),
        ),
      );
      return (ticket: ticket, queuedOffline: true);
    }

    final updated = await _remote.transitionTask(
      ticketId: ticket.id,
      action: 'start',
      idempotencyKey: key,
    );
    await _local.upsertCachedTask(updated);
    return (ticket: updated, queuedOffline: false);
  }

  @override
  Future<({Ticket ticket, bool queuedOffline})> finishWork(
    Ticket ticket,
  ) async {
    if (!ticket.hasPhotoAfter) {
      throw const AppFailure('Ambil foto hasil perbaikan terlebih dahulu.');
    }
    if (!ticket.isChecklistComplete) {
      throw const AppFailure(
        'Lengkapi semua 3 daftar pemeriksaan sebelum menyelesaikan tugas.',
      );
    }
    final key = _uuid.v4();
    if (await _shouldRunOffline()) {
      await _local.enqueue(
        OfflineQueueItem(
          idempotencyKey: key,
          ticketId: ticket.id,
          actionType: 'finish',
          payload: const {},
          createdAt: DateTime.now().toUtc(),
        ),
      );
      return (ticket: ticket, queuedOffline: true);
    }

    final updated = await _remote.transitionTask(
      ticketId: ticket.id,
      action: 'finish',
      idempotencyKey: key,
    );
    await _local.upsertCachedTask(updated);
    return (ticket: updated, queuedOffline: false);
  }

  @override
  Future<int> syncOfflineQueue() async {
    if (_local.getOfflineMode()) return 0;
    if (!(await _connectivity.hasInternet())) return 0;

    final queue = _local.getQueue();
    var syncedCount = 0;

    for (final item in queue) {
      switch (item.actionType) {
        case 'upload_before':
        case 'upload_after':
          if (item.localFilePath != null) {
            final file = File(item.localFilePath!);
            if (file.existsSync()) {
              final bytes = await file.readAsBytes();
              await _remote.uploadPhoto(
                ticketId: item.ticketId,
                isBefore: item.actionType == 'upload_before',
                bytes: bytes,
              );
            }
          }
        case 'update_checklist':
          await _remote.updateChecklist(
            ticketId: item.ticketId,
            atap: item.payload['atap'] as bool? ?? false,
            air: item.payload['air'] as bool? ?? false,
            listrik: item.payload['listrik'] as bool? ?? false,
          );
        case 'add_material':
          await _remote.addMaterial(
            ticketId: item.ticketId,
            itemName: item.payload['item_name'] as String? ?? '',
            amount: (item.payload['amount'] as num?)?.toInt() ?? 0,
            idempotencyKey: item.idempotencyKey,
          );
        case 'start':
          await _remote.transitionTask(
            ticketId: item.ticketId,
            action: 'start',
            idempotencyKey: item.idempotencyKey,
          );
        case 'finish':
          await _remote.transitionTask(
            ticketId: item.ticketId,
            action: 'finish',
            idempotencyKey: item.idempotencyKey,
          );
      }
      await _local.removeQueueItem(item.idempotencyKey);
      syncedCount++;
    }

    final refreshed = await _remote.getAssignedTasks();
    await _local.saveCachedTasks(refreshed);
    return syncedCount;
  }
}
