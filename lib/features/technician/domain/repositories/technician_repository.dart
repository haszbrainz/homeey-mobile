import 'dart:typed_data';

import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/technician/domain/entities/offline_queue_item.dart';

abstract class TechnicianRepository {
  bool get isOfflineMode;
  Future<void> setOfflineMode(bool offline);
  List<OfflineQueueItem> getPendingQueue();

  Future<List<Ticket>> getAssignedTasks();

  Future<Ticket> savePhoto({
    required Ticket ticket,
    required bool isBefore,
    required Uint8List bytes,
  });

  Future<Ticket> updateChecklist({
    required Ticket ticket,
    required bool atap,
    required bool air,
    required bool listrik,
  });

  Future<Ticket> addMaterial({
    required Ticket ticket,
    required String itemName,
    required int amount,
  });

  Future<({Ticket ticket, bool queuedOffline})> startWork(Ticket ticket);

  Future<({Ticket ticket, bool queuedOffline})> finishWork(Ticket ticket);

  Future<int> syncOfflineQueue();
}
