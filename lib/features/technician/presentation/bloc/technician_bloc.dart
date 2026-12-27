import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/core/services/connectivity_service.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/technician/domain/entities/offline_queue_item.dart';
import 'package:homeey_mobile/features/technician/domain/usecases/technician_usecases.dart';

part 'technician_bloc.freezed.dart';
part 'technician_event.dart';
part 'technician_state.dart';

class TechnicianBloc extends Bloc<TechnicianEvent, TechnicianState> {
  TechnicianBloc({
    required GetTechnicianTasksUsecase getTasksUsecase,
    required ToggleTechnicianOfflineModeUsecase offlineModeUsecase,
    required SaveTaskPhotoUsecase savePhotoUsecase,
    required UpdateTaskChecklistUsecase updateChecklistUsecase,
    required AddTaskMaterialUsecase addMaterialUsecase,
    required StartTaskUsecase startTaskUsecase,
    required FinishTaskUsecase finishTaskUsecase,
    required ConnectivityService connectivityService,
  }) : _getTasks = getTasksUsecase,
       _offline = offlineModeUsecase,
       _savePhoto = savePhotoUsecase,
       _updateChecklist = updateChecklistUsecase,
       _addMaterial = addMaterialUsecase,
       _startTask = startTaskUsecase,
       _finishTask = finishTaskUsecase,
       super(
         TechnicianState(
           isOfflineMode: offlineModeUsecase.isOffline,
           pendingQueue: offlineModeUsecase.pendingQueue,
         ),
       ) {
    on<_LoadTasks>(_onLoadTasks);
    on<_OfflineModeToggled>(_onOfflineModeToggled);
    on<_SyncRequested>(_onSyncRequested);
    on<_PhotoCaptured>(_onPhotoCaptured);
    on<_ChecklistChanged>(_onChecklistChanged);
    on<_MaterialAdded>(_onMaterialAdded);
    on<_StartWorkPressed>(_onStartWork);
    on<_FinishWorkPressed>(_onFinishWork);
    on<_ClearFeedback>(_onClearFeedback);
    on<_ResetTechnician>(_onReset);

    _connSub = connectivityService.onStatusChanged.listen((online) {
      if (online && !state.isOfflineMode && state.pendingQueue.isNotEmpty) {
        add(const TechnicianEvent.syncRequested());
      }
    });
  }

  final GetTechnicianTasksUsecase _getTasks;
  final ToggleTechnicianOfflineModeUsecase _offline;
  final SaveTaskPhotoUsecase _savePhoto;
  final UpdateTaskChecklistUsecase _updateChecklist;
  final AddTaskMaterialUsecase _addMaterial;
  final StartTaskUsecase _startTask;
  final FinishTaskUsecase _finishTask;
  StreamSubscription<bool>? _connSub;

  List<Ticket> _replaceTask(Ticket updated) =>
      state.tasks.map((t) => t.id == updated.id ? updated : t).toList();

  Future<void> _onLoadTasks(
    _LoadTasks event,
    Emitter<TechnicianState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
        isOfflineMode: _offline.isOffline,
        pendingQueue: _offline.pendingQueue,
      ),
    );
    try {
      final list = await _getTasks();
      emit(
        state.copyWith(
          isLoading: false,
          tasks: list,
          pendingQueue: _offline.pendingQueue,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onOfflineModeToggled(
    _OfflineModeToggled event,
    Emitter<TechnicianState> emit,
  ) async {
    await _offline.setOffline(event.isOffline);
    emit(
      state.copyWith(
        isOfflineMode: event.isOffline,
        pendingQueue: _offline.pendingQueue,
        errorMessage: null,
      ),
    );
    if (!event.isOffline) {
      add(const TechnicianEvent.syncRequested());
    }
  }

  Future<void> _onSyncRequested(
    _SyncRequested event,
    Emitter<TechnicianState> emit,
  ) async {
    if (state.isOfflineMode) return;
    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      final count = await _offline.sync();
      final list = await _getTasks();
      emit(
        state.copyWith(
          isSubmitting: false,
          tasks: list,
          pendingQueue: _offline.pendingQueue,
          successMessage: count > 0 ? '$count catatan berhasil dikirim.' : null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          pendingQueue: _offline.pendingQueue,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onPhotoCaptured(
    _PhotoCaptured event,
    Emitter<TechnicianState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      final updated = await _savePhoto(
        ticket: event.ticket,
        isBefore: event.isBefore,
        bytes: event.bytes,
      );
      emit(
        state.copyWith(
          isSubmitting: false,
          tasks: _replaceTask(updated),
          pendingQueue: _offline.pendingQueue,
          successMessage: event.isBefore
              ? 'Foto kondisi awal tersimpan.'
              : 'Foto hasil perbaikan tersimpan.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onChecklistChanged(
    _ChecklistChanged event,
    Emitter<TechnicianState> emit,
  ) async {
    try {
      final updated = await _updateChecklist(
        ticket: event.ticket,
        atap: event.atap,
        air: event.air,
        listrik: event.listrik,
      );
      emit(
        state.copyWith(
          tasks: _replaceTask(updated),
          pendingQueue: _offline.pendingQueue,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: ErrorMapper.mapMessage(e)));
    }
  }

  Future<void> _onMaterialAdded(
    _MaterialAdded event,
    Emitter<TechnicianState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      final updated = await _addMaterial(
        ticket: event.ticket,
        itemName: event.itemName,
        amount: event.amount,
      );
      emit(
        state.copyWith(
          isSubmitting: false,
          tasks: _replaceTask(updated),
          pendingQueue: _offline.pendingQueue,
          successMessage: 'Catatan biaya ditambahkan.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onStartWork(
    _StartWorkPressed event,
    Emitter<TechnicianState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      final res = await _startTask(event.ticket);
      emit(
        state.copyWith(
          isSubmitting: false,
          tasks: _replaceTask(res.ticket),
          pendingQueue: _offline.pendingQueue,
          successMessage: res.queuedOffline
              ? 'Tersimpan di HP. Akan dikirim otomatis saat ada internet.'
              : 'Perbaikan dimulai.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> _onFinishWork(
    _FinishWorkPressed event,
    Emitter<TechnicianState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    try {
      final res = await _finishTask(event.ticket);
      emit(
        state.copyWith(
          isSubmitting: false,
          tasks: _replaceTask(res.ticket),
          pendingQueue: _offline.pendingQueue,
          successMessage: res.queuedOffline
              ? 'Tersimpan di HP. Akan dikirim otomatis saat ada internet.'
              : 'Hasil perbaikan terkirim. Menunggu persetujuan penghuni.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  void _onClearFeedback(_ClearFeedback event, Emitter<TechnicianState> emit) {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  void _onReset(_ResetTechnician event, Emitter<TechnicianState> emit) {
    emit(const TechnicianState());
  }

  @override
  Future<void> close() {
    _connSub?.cancel();
    return super.close();
  }
}
