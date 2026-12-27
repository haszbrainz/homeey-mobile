import 'package:homeey_mobile/features/safety/domain/entities/safety_report.dart';

class SafetyLogModel extends SafetyLog {
  const SafetyLogModel({
    required super.id,
    required super.reportId,
    required super.stage,
    required super.label,
    required super.actorName,
    required super.createdAt,
  });

  factory SafetyLogModel.fromJson(Map<String, dynamic> json) => SafetyLogModel(
    id: json['id'] as String? ?? '',
    reportId: json['report_id'] as String? ?? '',
    stage: (json['stage'] as num?)?.toInt() ?? 0,
    label: json['label'] as String? ?? '',
    actorName: json['actor_name'] as String? ?? 'Sistem',
    createdAt:
        DateTime.tryParse(json['created_at'] as String? ?? '') ??
        DateTime.now(),
  );
}

class SafetyReportModel extends SafetyReport {
  const SafetyReportModel({
    required super.id,
    required super.reportNumber,
    required super.estateId,
    required super.kind,
    required super.reportType,
    required super.targetLocation,
    required super.description,
    required super.isAnonymous,
    required super.reporterDisplay,
    required super.priority,
    required super.stage,
    required super.handlerName,
    super.respondedAt,
    super.resolvedAt,
    required super.createdAt,
    super.logs = const [],
  });

  factory SafetyReportModel.fromJson(Map<String, dynamic> json) {
    final rawLogs = json['safety_logs'] as List<dynamic>? ?? const [];
    final parsedLogs =
        rawLogs
            .whereType<Map<String, dynamic>>()
            .map(SafetyLogModel.fromJson)
            .toList()
          ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

    final isAnon = json['is_anonymous'] as bool? ?? false;
    final kind = json['kind'] as String? ?? 'observation';
    final reporterUnit = json['reporter_unit'] as String? ?? '';
    final reporterDisplay =
        json['reporter_display'] as String? ??
        (kind == 'observation' && isAnon ? 'Anonim' : 'Unit $reporterUnit');

    return SafetyReportModel(
      id: (json['id'] ?? json['report_id']) as String,
      reportNumber: (json['report_number'] as num?)?.toInt() ?? 0,
      estateId: json['estate_id'] as String? ?? '',
      kind: kind,
      reportType: json['report_type'] as String? ?? '',
      targetLocation: json['target_location'] as String? ?? '',
      description: json['description'] as String? ?? '',
      isAnonymous: isAnon,
      reporterDisplay: reporterDisplay,
      priority: json['priority'] as String? ?? 'Normal',
      stage: (json['stage'] as num?)?.toInt() ?? 0,
      handlerName: json['handler_name'] as String? ?? '',
      respondedAt: DateTime.tryParse(json['responded_at'] as String? ?? ''),
      resolvedAt: DateTime.tryParse(json['resolved_at'] as String? ?? ''),
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      logs: parsedLogs,
    );
  }
}
