import 'package:equatable/equatable.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';

class SafetyLog extends Equatable {
  const SafetyLog({
    required this.id,
    required this.reportId,
    required this.stage,
    required this.label,
    required this.actorName,
    required this.createdAt,
  });

  final String id;
  final String reportId;
  final int stage;
  final String label;
  final String actorName;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, reportId, stage, label, actorName, createdAt];
}

class SafetyReport extends Equatable {
  const SafetyReport({
    required this.id,
    required this.reportNumber,
    required this.estateId,
    required this.kind,
    required this.reportType,
    required this.targetLocation,
    required this.description,
    required this.isAnonymous,
    required this.reporterDisplay,
    required this.priority,
    required this.stage,
    required this.handlerName,
    this.respondedAt,
    this.resolvedAt,
    required this.createdAt,
    this.logs = const [],
  });

  final String id;
  final int reportNumber;
  final String estateId;
  final String kind; // 'sos' | 'observation'
  final String reportType;
  final String targetLocation;
  final String description;
  final bool isAnonymous;
  final String reporterDisplay; // 'Anonim' or 'Unit B-12'
  final String priority;
  final int stage;
  final String handlerName;
  final DateTime? respondedAt;
  final DateTime? resolvedAt;
  final DateTime createdAt;
  final List<SafetyLog> logs;

  bool get isSos => kind == 'sos';
  bool get isResolved => stage >= 3;

  bool get isLate {
    if (stage != 0) return false;
    final mins = DateTime.now().difference(createdAt).inMinutes;
    return mins > (isSos ? 5 : 30);
  }

  List<String> get stageLabels => isSos
      ? HomeeyConstants.sosStageLabels
      : HomeeyConstants.observationStageLabels;

  String get currentStageLabel => stageLabels[stage.clamp(0, 3)];

  String? get nextStageLabel => stage < 3 ? stageLabels[stage + 1] : null;

  @override
  List<Object?> get props => [
    id,
    reportNumber,
    kind,
    reportType,
    targetLocation,
    description,
    isAnonymous,
    reporterDisplay,
    priority,
    stage,
    handlerName,
    respondedAt,
    resolvedAt,
    createdAt,
    logs,
  ];
}
