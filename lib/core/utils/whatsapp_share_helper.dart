import 'package:flutter/services.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/services/domain/entities/service_order.dart';
import 'package:url_launcher/url_launcher.dart';

/// Builds clean WhatsApp recaps and opens WhatsApp directly via `whatsapp://`
/// or `https://wa.me/` with automatic clipboard fallback if WhatsApp is absent.
class WhatsappShareHelper {
  const WhatsappShareHelper._();

  static String sanitizePhone(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('0')) {
      return '62${digits.substring(1)}';
    }
    return digits;
  }

  static Uri buildWebUri({required String message, String? phone}) {
    final encoded = Uri.encodeComponent(message);
    final cleanedPhone = phone == null ? '' : sanitizePhone(phone);
    return Uri(
      scheme: 'https',
      host: 'wa.me',
      path: cleanedPhone.isEmpty ? '/' : '/$cleanedPhone',
      query: 'text=$encoded',
    );
  }

  static Uri buildNativeUri({required String message, String? phone}) {
    final encoded = Uri.encodeComponent(message);
    final cleanedPhone = phone == null ? '' : sanitizePhone(phone);
    final query = cleanedPhone.isEmpty
        ? 'text=$encoded'
        : 'phone=$cleanedPhone&text=$encoded';
    return Uri(scheme: 'whatsapp', host: 'send', query: query);
  }

  /// Opens native WhatsApp directly via `whatsapp://send`.
  /// Never redirects to Chrome unless [allowBrowserFallback] is explicitly true.
  /// If WhatsApp is not installed, copies [message] to clipboard and returns `false`.
  static Future<bool> openWhatsApp({
    required String message,
    String? phone,
    bool allowBrowserFallback = false,
  }) async {
    final nativeUri = buildNativeUri(message: message, phone: phone);
    try {
      if (await launchUrl(nativeUri, mode: LaunchMode.externalApplication)) {
        return true;
      }
    } catch (_) {}

    if (allowBrowserFallback) {
      final webUri = buildWebUri(message: message, phone: phone);
      try {
        if (await launchUrl(webUri, mode: LaunchMode.externalApplication)) {
          return true;
        }
      } catch (_) {}
    }

    await Clipboard.setData(ClipboardData(text: message));
    return false;
  }

  static String formatHouseRecap({
    required String unitCode,
    required RaporRumah rapor,
    required DateTime warrantyEndDate,
    required List<Ticket> tickets,
    DateTime? generatedAt,
  }) {
    final now = generatedAt ?? DateTime.now();
    final remainingMonths = HomeeyFormatters.remainingMonthsUntil(
      warrantyEndDate,
      now: now,
    );
    final activeCount = tickets.where((t) => !t.isCompleted).length;
    final completed = tickets.where((t) => t.isCompleted).toList();

    final buffer = StringBuffer()
      ..writeln(
        'Halo, ini rekap kondisi rumah Blok $unitCode, ${HomeeyConstants.estateName} per ${HomeeyFormatters.dateShort(now)}.',
      )
      ..writeln()
      ..writeln('*Rapor Rumah ${rapor.total}/100 (${rapor.band})*')
      ..writeln('Atap ${rapor.atap}/100')
      ..writeln('Dinding ${rapor.dinding}/100')
      ..writeln('Air ${rapor.air}/100')
      ..writeln('Listrik ${rapor.listrik}/100')
      ..writeln()
      ..writeln('*Garansi Rumah*')
      ..writeln(
        'Masih berlaku $remainingMonths bulan sampai ${HomeeyFormatters.dateShort(warrantyEndDate)}.',
      )
      ..writeln()
      ..writeln('*Ringkasan Laporan*')
      ..writeln(
        'Ada $activeCount laporan yang sedang berjalan dan ${completed.length} laporan sudah selesai.',
      );

    if (completed.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('*Perbaikan Terakhir*');
      for (final t in completed.take(2)) {
        final cat = HomeeyConstants.categoryByCode(t.category);
        buffer.writeln(
          '${cat.label} di ${t.location} (${HomeeyFormatters.dateShort(t.confirmedAt ?? t.createdAt)})',
        );
      }
    }

    buffer
      ..writeln()
      ..write('Dikirim dari Homeey');

    return buffer.toString();
  }

  static String formatTicketRecap(Ticket ticket) {
    final cat = HomeeyConstants.categoryByCode(ticket.category);
    final tech = ticket.technicianName.isNotEmpty
        ? 'Teknisi yang menangani ${ticket.technicianName}.'
        : 'Teknisi belum ditugaskan.';
    final stageLabel =
        HomeeyConstants.ticketStageLabels[ticket.stage.clamp(
          0,
          HomeeyConstants.ticketStageLabels.length - 1,
        )];
    final statusText = ticket.isCompleted
        ? 'selesai'
        : stageLabel.toLowerCase();
    final severityText = HomeeyConstants.severityLabel(
      ticket.severity,
    ).toLowerCase();

    final buffer = StringBuffer()
      ..writeln(
        'Halo, ini ringkasan Laporan ${ticket.ticketNumber} untuk Blok ${ticket.unitCode}, ${HomeeyConstants.estateName}.',
      )
      ..writeln()
      ..writeln('*${cat.label} di ${ticket.location}*')
      ..writeln('Status saat ini $statusText (tingkat $severityText).')
      ..writeln(tech)
      ..writeln(
        'Dilaporkan pada ${HomeeyFormatters.dateTimeShort(ticket.createdAt)}.',
      )
      ..writeln()
      ..writeln('Keterangan')
      ..writeln(ticket.description)
      ..writeln()
      ..write('Dikirim dari Homeey');

    return buffer.toString();
  }

  static String formatManagerGreeting({
    required String residentName,
    required String unitCode,
  }) {
    final unitPart = unitCode.isNotEmpty ? ' dari Blok $unitCode' : '';
    return 'Halo Pengelola ${HomeeyConstants.estateName}, saya $residentName$unitPart. '
        'Saya ingin menanyakan informasi layanan rumah lewat Homeey.';
  }

  static String formatServiceOrderRecap(ServiceOrder order) {
    final buffer = StringBuffer()
      ..writeln(
        'Halo, ini ringkasan Pesanan ${order.orderNumber} untuk Blok ${order.unitCode}, ${HomeeyConstants.estateName}.',
      )
      ..writeln()
      ..writeln('*${order.serviceName}*')
      ..writeln(
        '${order.optionLabel} sebanyak ${order.quantity} ${order.unitLabel}.',
      )
      ..writeln('Jadwal kedatangan ${order.scheduleSlot.toLowerCase()}.')
      ..writeln('Perkiraan biaya ${HomeeyFormatters.rupiah(order.totalPrice)}.')
      ..writeln('Status saat ini ${order.statusLabel.toLowerCase()}.');

    if (order.note.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('Catatan')
        ..writeln(order.note);
    }

    buffer
      ..writeln()
      ..write('Dikirim dari Homeey');

    return buffer.toString();
  }
}
