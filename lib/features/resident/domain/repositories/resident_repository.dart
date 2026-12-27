import 'dart:typed_data';

import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';

abstract class ResidentRepository {
  Future<ResidentDashboardData> getDashboard({
    required String estateId,
    required String unitCode,
  });

  Future<List<Ticket>> getUnitTickets();

  Future<Ticket> createTicket({
    required String category,
    required String location,
    required String description,
    Uint8List? photoBytes,
    String? photoExtension,
  });

  Future<Ticket> confirmTicket(String ticketId);

  Future<Ticket> reopenTicket(String ticketId);

  Future<List<bool>> toggleMaintenanceChecklist({
    required String estateId,
    required String unitCode,
    required int itemIndex,
    required bool isChecked,
  });
}
