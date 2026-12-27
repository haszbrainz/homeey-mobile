import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class TicketCategoryMeta {
  const TicketCategoryMeta({
    required this.code,
    required this.label,
    required this.defaultSeverity,
    required this.icon,
  });

  final String code;
  final String label;
  final String defaultSeverity;
  final IconData icon;
}

class DemoAccountMeta {
  const DemoAccountMeta({
    required this.username,
    required this.password,
    required this.displayName,
    required this.role,
    required this.roleLabel,
    this.unitCode,
  });

  final String username;
  final String password;
  final String displayName;
  final String role;
  final String roleLabel;
  final String? unitCode;
}

class EmergencyPhoneMeta {
  const EmergencyPhoneMeta({required this.number, required this.label});

  final String number;
  final String label;
}

class ServiceOptionMeta {
  const ServiceOptionMeta({
    required this.code,
    required this.label,
    required this.subtitle,
    required this.price,
    required this.unitLabel,
  });

  final String code;
  final String label;
  final String subtitle;
  final int price;
  final String unitLabel;
}

class EstateServiceMeta {
  const EstateServiceMeta({
    required this.code,
    required this.label,
    required this.shortDescription,
    required this.etaLabel,
    required this.providerLabel,
    required this.options,
  });

  final String code;
  final String label;
  final String shortDescription;
  final String etaLabel;
  final String providerLabel;
  final List<ServiceOptionMeta> options;
}

class HomeeyConstants {
  const HomeeyConstants._();

  static const String estateName = 'Taman Lestari';
  static const String authEmailDomain = 'homeey.app';
  static const String authCallbackRedirectUrl = 'homeey://auth-callback';
  static const String resetPasswordRedirectUrl = 'homeey://reset-password';

  static const List<String> mobileAllowedRoles = [
    'penghuni',
    'teknisi',
    'keamanan',
  ];

  static const List<String> webOnlyRoles = ['master', 'pengelola', 'developer'];

  static const List<TicketCategoryMeta> ticketCategories = [
    TicketCategoryMeta(
      code: 'kebocoran_air',
      label: 'Kebocoran Air',
      defaultSeverity: 'tinggi',
      icon: LucideIcons.droplets,
    ),
    TicketCategoryMeta(
      code: 'kerusakan_bangunan',
      label: 'Kerusakan Bangunan',
      defaultSeverity: 'sedang',
      icon: LucideIcons.brickWall,
    ),
    TicketCategoryMeta(
      code: 'gangguan_listrik',
      label: 'Gangguan Listrik',
      defaultSeverity: 'tinggi',
      icon: LucideIcons.zap,
    ),
    TicketCategoryMeta(
      code: 'kelembapan_jamur',
      label: 'Kelembapan & Jamur',
      defaultSeverity: 'sedang',
      icon: LucideIcons.cloudRain,
    ),
    TicketCategoryMeta(
      code: 'drainase_genangan',
      label: 'Drainase & Genangan',
      defaultSeverity: 'sedang',
      icon: LucideIcons.waves,
    ),
    TicketCategoryMeta(
      code: 'lainnya',
      label: 'Lainnya',
      defaultSeverity: 'rendah',
      icon: LucideIcons.ellipsis,
    ),
  ];

  static TicketCategoryMeta categoryByCode(String code) => ticketCategories
      .firstWhere((c) => c.code == code, orElse: () => ticketCategories.last);

  static const List<EstateServiceMeta> estateServices = [
    EstateServiceMeta(
      code: 'galon_gas',
      label: 'Pesan Galon',
      shortDescription:
          'Antar galon air mineral, isi ulang, dan gas ke depan rumah.',
      etaLabel: 'Estimasi 20 sampai 45 menit',
      providerLabel: 'Koperasi Taman Lestari',
      options: [
        ServiceOptionMeta(
          code: 'galon_mineral',
          label: 'Galon Air Mineral 19L',
          subtitle: 'Tukar galon kosong, segel asli pabrik',
          price: 22000,
          unitLabel: 'galon',
        ),
        ServiceOptionMeta(
          code: 'galon_ro',
          label: 'Isi Ulang Air RO 19L',
          subtitle: 'Depot resmi kawasan, higienis setiap hari',
          price: 8000,
          unitLabel: 'galon',
        ),
        ServiceOptionMeta(
          code: 'gas_lpg_12',
          label: 'Gas LPG 12 kg',
          subtitle: 'Termasuk bantu pasang regulator di dapur',
          price: 215000,
          unitLabel: 'tabung',
        ),
      ],
    ),
    EstateServiceMeta(
      code: 'laundry',
      label: 'Laundry',
      shortDescription:
          'Jemput dan antar cucian bersih langsung ke rumah Anda.',
      etaLabel: 'Penjemputan 30 sampai 60 menit',
      providerLabel: 'Laundry Mitra Kawasan',
      options: [
        ServiceOptionMeta(
          code: 'cuci_lipat',
          label: 'Cuci dan Lipat (per kg)',
          subtitle: 'Selesai 2 hari, wangi lembut, rapi terlipat',
          price: 8000,
          unitLabel: 'kg',
        ),
        ServiceOptionMeta(
          code: 'cuci_setrika',
          label: 'Cuci dan Setrika (per kg)',
          subtitle: 'Selesai 2 hari, siap langsung masuk lemari',
          price: 10000,
          unitLabel: 'kg',
        ),
        ServiceOptionMeta(
          code: 'cuci_bedcover',
          label: 'Cuci Bedcover atau Sprei',
          subtitle: 'Perawatan khusus kain besar dan tebal',
          price: 35000,
          unitLabel: 'buah',
        ),
      ],
    ),
    EstateServiceMeta(
      code: 'bersih_rumah',
      label: 'Bersih Rumah',
      shortDescription:
          'Bantu sapu, pel, kamar mandi, hingga cuci sofa di rumah.',
      etaLabel: 'Petugas datang sesuai jadwal pilihan',
      providerLabel: 'Tim Kebersihan Homeey',
      options: [
        ServiceOptionMeta(
          code: 'bersih_harian',
          label: 'Bersih Harian (2 jam)',
          subtitle: 'Sapu, pel, lap debu, dan kamar mandi',
          price: 75000,
          unitLabel: 'sesi',
        ),
        ServiceOptionMeta(
          code: 'bersih_lengkap',
          label: 'Bersih Menyeluruh (4 jam)',
          subtitle: 'Seluruh ruangan, dapur, kaca, dan teras',
          price: 140000,
          unitLabel: 'sesi',
        ),
        ServiceOptionMeta(
          code: 'cuci_sofa',
          label: 'Cuci Sofa atau Karpet',
          subtitle: 'Vakum basah dan pengeringan cepat',
          price: 120000,
          unitLabel: 'unit',
        ),
      ],
    ),
    EstateServiceMeta(
      code: 'servis_ac',
      label: 'Servis AC',
      shortDescription:
          'Cuci AC rutin, cek freon, dan perbaikan unit tidak dingin.',
      etaLabel: 'Teknisi datang sesuai jadwal pilihan',
      providerLabel: 'Teknisi AC Mitra Homeey',
      options: [
        ServiceOptionMeta(
          code: 'cuci_ac',
          label: 'Cuci AC Standar',
          subtitle: 'Bersihkan filter, evaporator, dan unit luar',
          price: 75000,
          unitLabel: 'unit',
        ),
        ServiceOptionMeta(
          code: 'cuci_freon',
          label: 'Cuci AC dan Cek Freon',
          subtitle: 'Cuci menyeluruh sekaligus cek tekanan freon',
          price: 125000,
          unitLabel: 'unit',
        ),
        ServiceOptionMeta(
          code: 'cek_ac',
          label: 'Perbaikan AC Tidak Dingin',
          subtitle: 'Pengecekan kendala kebocoran atau kelistrikan',
          price: 150000,
          unitLabel: 'unit',
        ),
      ],
    ),
    EstateServiceMeta(
      code: 'taman_rumput',
      label: 'Taman & Rumput',
      shortDescription:
          'Potong rumput halaman, pangkas tanaman, dan rapikan pot.',
      etaLabel: 'Petugas datang sesuai jadwal pilihan',
      providerLabel: 'Tim Pertamanan Kawasan',
      options: [
        ServiceOptionMeta(
          code: 'potong_rumput',
          label: 'Potong Rumput Halaman',
          subtitle: 'Termasuk merapikan pinggiran dan buang potongan',
          price: 65000,
          unitLabel: 'halaman',
        ),
        ServiceOptionMeta(
          code: 'rawat_tanaman',
          label: 'Rapikan Tanaman dan Pot',
          subtitle: 'Pangkas ranting, gemburkan tanah, dan pupuk dasar',
          price: 85000,
          unitLabel: 'sesi',
        ),
        ServiceOptionMeta(
          code: 'paket_taman',
          label: 'Paket Taman Lengkap',
          subtitle: 'Potong rumput sekaligus perawatan seluruh tanaman',
          price: 130000,
          unitLabel: 'sesi',
        ),
      ],
    ),
    EstateServiceMeta(
      code: 'cuci_kendaraan',
      label: 'Cuci Kendaraan',
      shortDescription:
          'Cuci motor atau mobil panggilan langsung di carport rumah.',
      etaLabel: 'Petugas datang 30 sampai 60 menit',
      providerLabel: 'Mitra Cuci Panggilan Kawasan',
      options: [
        ServiceOptionMeta(
          code: 'cuci_motor',
          label: 'Cuci Motor di Rumah',
          subtitle: 'Cuci salju, semir ban, dan lap kanebo',
          price: 25000,
          unitLabel: 'unit',
        ),
        ServiceOptionMeta(
          code: 'cuci_mobil',
          label: 'Cuci Mobil Luar Dalam',
          subtitle: 'Cuci bodi, velg, dan pembersihan kabin',
          price: 60000,
          unitLabel: 'unit',
        ),
        ServiceOptionMeta(
          code: 'cuci_mobil_vakum',
          label: 'Cuci Mobil dan Vakum',
          subtitle: 'Cuci lengkap ditambah vakum karpet serta jok',
          price: 75000,
          unitLabel: 'unit',
        ),
      ],
    ),
  ];

  static EstateServiceMeta serviceByCode(String code) => estateServices
      .firstWhere((s) => s.code == code, orElse: () => estateServices.first);

  static const List<String> serviceScheduleSlots = [
    'Secepatnya',
    'Pagi (08.00 - 11.00)',
    'Siang (13.00 - 16.00)',
    'Sore (16.00 - 18.00)',
  ];

  static const List<String> ticketLocations = [
    'Ruang Tamu',
    'Kamar Tidur',
    'Dapur',
    'Kamar Mandi',
    'Atap / Plafon',
    'Halaman',
  ];

  static const List<String> ticketStageLabels = [
    'Laporan diterima',
    'Sedang dicek pengelola',
    'Teknisi ditugaskan',
    'Sedang diperbaiki',
    'Menunggu persetujuan Anda',
  ];

  static const List<String> inspectionChecklistLabels = [
    'Atap & plafon',
    'Instalasi air',
    'Instalasi listrik',
  ];

  static const List<String> seasonalMaintenanceItems = [
    'Bersihkan talang air sebelum musim hujan',
    'Periksa sambungan pipa kamar mandi',
    'Cek sekring (MCB) dan stop kontak',
    'Periksa retak halus pada dinding',
  ];

  static const List<String> warrantyCoverageItems = [
    'Struktur bangunan (plafon, dinding, atap)',
    'Instalasi air dan sanitasi',
    'Instalasi listrik',
    'Komponen standar rumah',
  ];

  static const List<EmergencyPhoneMeta> officialEmergencyPhones = [
    EmergencyPhoneMeta(number: '112', label: '112 Darurat'),
    EmergencyPhoneMeta(number: '113', label: '113 Pemadam'),
    EmergencyPhoneMeta(number: '110', label: '110 Polisi'),
    EmergencyPhoneMeta(number: '118', label: '118 Ambulans'),
  ];

  static const List<String> sosTypes = [
    'Kebakaran',
    'Kebutuhan medis',
    'Korsleting / gas bocor',
    'Banjir / air masuk',
    'Keamanan / pencurian',
    'Lainnya',
  ];

  static const List<String> observationTypes = [
    'Orang asing mencurigakan',
    'Rumah kosong tetapi ada aktivitas',
    'Pintu atau pagar terbuka tidak wajar',
    'Suara keras atau perkelahian',
    'Asap atau bau menyengat',
    'Kebocoran air dari rumah lain',
    'Lainnya',
  ];

  static const List<String> sosStageLabels = [
    'Darurat diterima',
    'Petugas menuju lokasi',
    'Sedang ditangani',
    'Selesai',
  ];

  static const List<String> observationStageLabels = [
    'Laporan diterima',
    'Sedang diverifikasi',
    'Ditindaklanjuti',
    'Ditutup',
  ];

  static List<String> get allUnitCodes {
    const blocks = ['A', 'B', 'C', 'D'];
    return [
      for (final b in blocks)
        for (var i = 1; i <= 12; i++) '$b-${i.toString().padLeft(2, '0')}',
    ];
  }

  static const List<DemoAccountMeta> mobileDemoAccounts = [
    DemoAccountMeta(
      username: 'arif',
      password: 'arif123',
      displayName: 'Arif Pratama',
      role: 'penghuni',
      roleLabel: 'Penghuni',
      unitCode: 'B-12',
    ),
    DemoAccountMeta(
      username: 'dewi',
      password: 'dewi123',
      displayName: 'Dewi Lestari',
      role: 'penghuni',
      roleLabel: 'Penghuni',
      unitCode: 'A-03',
    ),
    DemoAccountMeta(
      username: 'budi',
      password: 'budi123',
      displayName: 'Budi Santoso',
      role: 'teknisi',
      roleLabel: 'Teknisi',
    ),
    DemoAccountMeta(
      username: 'sari',
      password: 'sari123',
      displayName: 'Sari Wulandari',
      role: 'teknisi',
      roleLabel: 'Teknisi',
    ),
    DemoAccountMeta(
      username: 'satpam',
      password: 'satpam123',
      displayName: 'Pak Yanto',
      role: 'keamanan',
      roleLabel: 'Keamanan',
    ),
  ];

  static String severityLabel(String severity) => switch (severity) {
    'tinggi' => 'Tinggi',
    'sedang' => 'Sedang',
    _ => 'Rendah',
  };

  static String deriveHouseArea(String category, String location) {
    if (location == 'Atap / Plafon' &&
        (category == 'kebocoran_air' || category == 'kerusakan_bangunan')) {
      return 'atap';
    }
    return switch (category) {
      'kebocoran_air' || 'drainase_genangan' => 'air',
      'gangguan_listrik' => 'listrik',
      _ => 'dinding',
    };
  }
}
