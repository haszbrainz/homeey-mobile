import 'package:intl/intl.dart';

class HomeeyFormatters {
  const HomeeyFormatters._();

  static final NumberFormat _rupiah = NumberFormat('#,##0', 'id_ID');

  static String rupiah(num amount) => 'Rp ${_rupiah.format(amount.round())}';

  static String dateTimeShort(DateTime dt) {
    final local = dt.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    final h = local.hour.toString().padLeft(2, '0');
    final m = local.minute.toString().padLeft(2, '0');
    return '${local.day} ${months[local.month - 1]}, $h.$m';
  }

  static String dateShort(DateTime dt) {
    final local = dt.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${local.day} ${months[local.month - 1]} ${local.year}';
  }

  static int remainingMonthsUntil(DateTime endDate, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff =
        (endDate.year - current.year) * 12 +
        (endDate.month - current.month) -
        (current.day > endDate.day ? 1 : 0);
    return diff < 0 ? 0 : diff;
  }

  static String raporBand(int score) {
    if (score >= 85) return 'Baik';
    if (score >= 70) return 'Perlu Cek';
    return 'Perlu Tindakan';
  }
}
