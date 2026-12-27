class AppFailure implements Exception {
  const AppFailure(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => message;
}

class ErrorMapper {
  const ErrorMapper._();

  static String mapMessage(Object error) {
    if (error is AppFailure) return error.message;
    final raw = error.toString();

    if (raw.contains('RATE_LIMIT_EXCEEDED')) {
      return 'Anda sudah mengirim 3 laporan dalam 1 jam terakhir. Coba lagi nanti.';
    }
    if (raw.contains('CANNOT_REPORT_OWN_UNIT')) {
      return 'Anda tidak dapat melaporkan rumah milik sendiri.';
    }
    if (raw.contains('DESCRIPTION_TOO_SHORT')) {
      return 'Tuliskan keterangan minimal 5 karakter.';
    }
    if (raw.contains('PHOTO_BEFORE_REQUIRED')) {
      return 'Ambil foto kondisi awal dulu sebelum mulai memperbaiki.';
    }
    if (raw.contains('PHOTO_AFTER_REQUIRED')) {
      return 'Ambil foto hasil perbaikan dulu sebelum menyelesaikan tugas.';
    }
    if (raw.contains('CHECKLIST_INCOMPLETE')) {
      return 'Lengkapi semua 3 daftar pemeriksaan sebelum menyelesaikan tugas.';
    }
    if (raw.contains('FORBIDDEN_UNIT') || raw.contains('FORBIDDEN_TASK')) {
      return 'Tindakan ini tidak tersedia untuk akun Anda.';
    }
    if (raw.contains('Invalid login credentials')) {
      return 'Email, nama pengguna, atau kata sandi belum cocok.';
    }
    if (raw.contains('Email not confirmed')) {
      return 'Email belum diverifikasi. Cek kotak masuk atau spam lalu ketuk tautan verifikasi.';
    }
    if (raw.contains('User already registered') ||
        raw.contains('already been registered')) {
      return 'Email ini sudah terdaftar. Silakan masuk atau atur ulang kata sandi.';
    }
    if (raw.contains('Password should be at least')) {
      return 'Kata sandi minimal 6 karakter.';
    }
    if (raw.contains('New password should be different')) {
      return 'Kata sandi baru harus berbeda dari kata sandi sebelumnya.';
    }
    if (raw.contains('email rate limit') ||
        raw.contains('over_email_send_rate_limit') ||
        raw.contains('only request this after')) {
      return 'Terlalu sering mengirim email. Tunggu sebentar lalu coba lagi.';
    }
    if (raw.contains('Unable to validate email') ||
        raw.contains('invalid format')) {
      return 'Format email belum benar. Periksa kembali alamat email Anda.';
    }
    if (raw.contains('SocketException') ||
        raw.contains('Failed host lookup') ||
        raw.contains('ClientException')) {
      return 'Tidak ada koneksi internet. Periksa jaringan Anda lalu coba lagi.';
    }
    return raw.replaceFirst('Exception: ', '');
  }
}
