import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/domain/usecases/resident_usecases.dart';

part 'resident_dashboard_cubit.freezed.dart';
part 'resident_dashboard_state.dart';

class ResidentDashboardCubit extends Cubit<ResidentDashboardState> {
  ResidentDashboardCubit({
    required GetResidentDashboardUsecase getDashboardUsecase,
    required ToggleMaintenanceChecklistUsecase toggleChecklistUsecase,
  }) : _getDashboardUsecase = getDashboardUsecase,
       _toggleChecklistUsecase = toggleChecklistUsecase,
       super(const ResidentDashboardState());

  final GetResidentDashboardUsecase _getDashboardUsecase;
  final ToggleMaintenanceChecklistUsecase _toggleChecklistUsecase;

  void reset() => emit(const ResidentDashboardState());

  Future<void> load({
    required String estateId,
    required String unitCode,
  }) async {
    final isDifferentUnit =
        state.data != null && state.data!.rapor.unitCode != unitCode;
    emit(
      state.copyWith(
        isLoading: true,
        data: isDifferentUnit ? null : state.data,
        errorMessage: null,
      ),
    );
    try {
      final data = await _getDashboardUsecase(
        estateId: estateId,
        unitCode: unitCode,
      );
      emit(state.copyWith(isLoading: false, data: data, errorMessage: null));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }

  Future<void> toggleChecklist({
    required String estateId,
    required String unitCode,
    required int index,
  }) async {
    final currentData = state.data;
    if (currentData == null) return;
    final nextVal = !currentData.maintenanceChecklist[index];
    final optimistic = List<bool>.from(currentData.maintenanceChecklist)
      ..[index] = nextVal;

    emit(
      state.copyWith(
        data: ResidentDashboardData(
          rapor: currentData.rapor,
          unitInfo: currentData.unitInfo,
          announcements: currentData.announcements,
          maintenanceChecklist: optimistic,
          activeTicketCount: currentData.activeTicketCount,
          completedTicketCount: currentData.completedTicketCount,
        ),
      ),
    );

    try {
      final saved = await _toggleChecklistUsecase(
        estateId: estateId,
        unitCode: unitCode,
        itemIndex: index,
        isChecked: nextVal,
      );
      emit(
        state.copyWith(
          data: ResidentDashboardData(
            rapor: currentData.rapor,
            unitInfo: currentData.unitInfo,
            announcements: currentData.announcements,
            maintenanceChecklist: saved,
            activeTicketCount: currentData.activeTicketCount,
            completedTicketCount: currentData.completedTicketCount,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          data: currentData,
          errorMessage: ErrorMapper.mapMessage(e),
        ),
      );
    }
  }
}
