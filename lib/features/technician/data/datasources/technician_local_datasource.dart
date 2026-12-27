import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:homeey_mobile/features/resident/data/models/ticket_model.dart';
import 'package:homeey_mobile/features/technician/domain/entities/offline_queue_item.dart';
import 'package:path_provider/path_provider.dart';

abstract class TechnicianLocalDataSource {
  bool getOfflineMode();
  Future<void> setOfflineMode(bool offline);
  List<TicketModel> getCachedTasks();
  Future<void> saveCachedTasks(List<TicketModel> tasks);
  Future<void> upsertCachedTask(TicketModel task);
  List<OfflineQueueItem> getQueue();
  Future<void> enqueue(OfflineQueueItem item);
  Future<void> removeQueueItem(String idempotencyKey);
  Future<String> persistLocalPhoto(Uint8List bytes, String fileName);
}

class TechnicianLocalDataSourceImpl implements TechnicianLocalDataSource {
  TechnicianLocalDataSourceImpl({
    required Box<dynamic> prefsBox,
    required Box<dynamic> tasksBox,
    required Box<dynamic> queueBox,
  }) : _prefsBox = prefsBox,
       _tasksBox = tasksBox,
       _queueBox = queueBox;

  static const String tasksBoxName = 'cached_tasks';
  static const String queueBoxName = 'offline_sync_queue';
  static const String _offlineKey = 'technician_offline_mode';

  final Box<dynamic> _prefsBox;
  final Box<dynamic> _tasksBox;
  final Box<dynamic> _queueBox;

  @override
  bool getOfflineMode() => _prefsBox.get(_offlineKey) as bool? ?? false;

  @override
  Future<void> setOfflineMode(bool offline) =>
      _prefsBox.put(_offlineKey, offline);

  @override
  List<TicketModel> getCachedTasks() {
    final result = <TicketModel>[];
    for (final raw in _tasksBox.values) {
      if (raw is String) {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        result.add(TicketModel.fromJson(decoded));
      }
    }
    result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return result;
  }

  @override
  Future<void> saveCachedTasks(List<TicketModel> tasks) async {
    await _tasksBox.clear();
    for (final t in tasks) {
      await _tasksBox.put(t.id, jsonEncode(t.toJson()));
    }
  }

  @override
  Future<void> upsertCachedTask(TicketModel task) async {
    await _tasksBox.put(task.id, jsonEncode(task.toJson()));
  }

  @override
  List<OfflineQueueItem> getQueue() {
    final items = <OfflineQueueItem>[];
    for (final raw in _queueBox.values) {
      if (raw is String) {
        items.add(
          OfflineQueueItem.fromJson(jsonDecode(raw) as Map<String, dynamic>),
        );
      }
    }
    items.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return items;
  }

  @override
  Future<void> enqueue(OfflineQueueItem item) async {
    await _queueBox.put(item.idempotencyKey, jsonEncode(item.toJson()));
  }

  @override
  Future<void> removeQueueItem(String idempotencyKey) async {
    await _queueBox.delete(idempotencyKey);
  }

  @override
  Future<String> persistLocalPhoto(Uint8List bytes, String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    final folder = Directory('${dir.path}/homeey_offline_photos');
    if (!folder.existsSync()) {
      await folder.create(recursive: true);
    }
    final file = File('${folder.path}/$fileName');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }
}
