import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/error/failures.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/theme/theme_cubit.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/domain/entities/unit_occupant_record.dart';
import 'package:homeey_mobile/features/auth/domain/entities/user_profile.dart';
import 'package:homeey_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:homeey_mobile/features/auth/domain/usecases/auth_usecases.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/complete_resident_profile_page.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/reset_password_page.dart';
import 'package:homeey_mobile/features/auth/presentation/pages/splash_page.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/house_handover_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/resident_profile_page.dart';
import 'package:homeey_mobile/features/safety/domain/entities/safety_report.dart';
import 'package:homeey_mobile/features/services/domain/entities/service_order.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_logo.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/rapor_summary_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show AuthChangeEvent;

class _FakeThemeCubit extends Cubit<HomeeyThemeMode> implements ThemeCubit {
  _FakeThemeCubit() : super(HomeeyThemeMode.light);

  @override
  Future<void> setTheme(HomeeyThemeMode mode) async => emit(mode);

  @override
  Future<void> toggleDark(bool isDark) async =>
      emit(isDark ? HomeeyThemeMode.dark : HomeeyThemeMode.light);
}

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository({this.initialProfile});

  final _controller = StreamController<AuthChangeEvent>.broadcast();
  UserProfile? initialProfile;

  @override
  Stream<AuthChangeEvent> get onAuthStateChange => _controller.stream;

  @override
  Future<UserProfile?> getCurrentProfile() async => initialProfile;

  @override
  Future<UserProfile> login({
    required String identifier,
    required String password,
  }) async => initialProfile!;

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  @override
  Future<void> updatePassword(String newPassword) async {}

  @override
  Future<void> logout() async {}

  @override
  Future<UserProfile> updatePrivacyConsents({
    required String userId,
    required bool consentSensor,
    required bool consentDeveloperTech,
    required bool consentWa,
  }) => throw UnimplementedError();

  @override
  Future<UserProfile> updateWhatsappPhone({
    required String userId,
    required String phoneWa,
  }) => throw UnimplementedError();

  @override
  Future<UserProfile> updateResidentProfile({
    required UserProfile currentProfile,
    required String fullName,
    required String residentType,
    required String residentEmail,
    required String phoneWa,
    required bool isInitialOnboarding,
  }) async => currentProfile.copyWith(
    fullName: fullName,
    residentType: residentType,
    residentEmail: residentEmail,
    phoneWa: phoneWa,
    isResidentProfileComplete: true,
    movedInAt: DateTime(2026, 12, 27),
  );

  @override
  Future<({UserProfile profile, List<UnitOccupantRecord> history})>
  handoverHouse({
    required UserProfile currentProfile,
    required String newFullName,
    required String newResidentType,
    required String newEmail,
    required String newPhoneWa,
    required String handoverNote,
    String? newPassword,
  }) async {
    final now = DateTime(2026, 12, 27);
    final updated = currentProfile.copyWith(
      fullName: newFullName,
      residentType: newResidentType,
      residentEmail: newEmail,
      phoneWa: newPhoneWa,
      isResidentProfileComplete: true,
      movedInAt: now,
    );
    return (
      profile: updated,
      history: [
        UnitOccupantRecord(
          id: 'h-2',
          unitCode: currentProfile.unitCode ?? 'B-12',
          occupantName: newFullName,
          residentType: newResidentType,
          startedAt: now,
          handoverNote: handoverNote,
        ),
        UnitOccupantRecord(
          id: 'h-1',
          unitCode: currentProfile.unitCode ?? 'B-12',
          occupantName: currentProfile.fullName,
          residentType: currentProfile.residentType,
          startedAt: DateTime(2025, 11, 20),
          endedAt: now,
          handoverNote: 'Penghuni awal',
        ),
      ],
    );
  }

  @override
  Future<List<UnitOccupantRecord>> getUnitOccupantHistory({
    required UserProfile currentProfile,
  }) async => [
    UnitOccupantRecord(
      id: 'h-1',
      unitCode: currentProfile.unitCode ?? 'B-12',
      occupantName: currentProfile.fullName,
      residentType: currentProfile.residentType,
      startedAt: DateTime(2025, 11, 20),
      handoverNote: 'Penghuni awal',
    ),
  ];

  void dispose() => _controller.close();
}

AuthBloc _createTestAuthBloc(_FakeAuthRepository repo) => AuthBloc(
  watchAuthChangesUsecase: WatchAuthChangesUsecase(repo),
  getCurrentProfileUsecase: GetCurrentProfileUsecase(repo),
  loginUsecase: LoginUsecase(repo),
  sendPasswordResetEmailUsecase: SendPasswordResetEmailUsecase(repo),
  updatePasswordUsecase: UpdatePasswordUsecase(repo),
  logoutUsecase: LogoutUsecase(repo),
  updatePrivacyConsentsUsecase: UpdatePrivacyConsentsUsecase(repo),
  updateWhatsappPhoneUsecase: UpdateWhatsappPhoneUsecase(repo),
  updateResidentProfileUsecase: UpdateResidentProfileUsecase(repo),
  handoverHouseUsecase: HandoverHouseUsecase(repo),
  getUnitOccupantHistoryUsecase: GetUnitOccupantHistoryUsecase(repo),
);

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  group('Homeey Business Rules', () {
    test(
      'Area Rapor Rumah memetakan Atap / Plafon ke area atap (Fix Bug #1)',
      () {
        expect(
          HomeeyConstants.deriveHouseArea('kebocoran_air', 'Atap / Plafon'),
          'atap',
        );
        expect(
          HomeeyConstants.deriveHouseArea(
            'kerusakan_bangunan',
            'Atap / Plafon',
          ),
          'atap',
        );
        expect(
          HomeeyConstants.deriveHouseArea('kebocoran_air', 'Dapur'),
          'air',
        );
        expect(
          HomeeyConstants.deriveHouseArea('gangguan_listrik', 'Ruang Tamu'),
          'listrik',
        );
        expect(
          HomeeyConstants.deriveHouseArea('kelembapan_jamur', 'Kamar Tidur'),
          'dinding',
        );
      },
    );

    test('Garansi Rumah menghitung sisa bulan dan tidak pernah negatif', () {
      final end = DateTime(2027, 11, 24);
      expect(
        HomeeyFormatters.remainingMonthsUntil(end, now: DateTime(2026, 12, 26)),
        10,
      );
      expect(
        HomeeyFormatters.remainingMonthsUntil(end, now: DateTime(2028, 1, 1)),
        0,
      );
    });

    test('Klasifikasi band Rapor Rumah sesuai ambang 85 dan 70', () {
      expect(HomeeyFormatters.raporBand(85), 'Baik');
      expect(HomeeyFormatters.raporBand(84), 'Perlu Cek');
      expect(HomeeyFormatters.raporBand(70), 'Perlu Cek');
      expect(HomeeyFormatters.raporBand(69), 'Perlu Tindakan');
    });

    test(
      'Gate Teknisi mewajibkan Foto Sebelum, Foto Sesudah & 3 Checklist',
      () {
        final base = Ticket(
          id: 't-1',
          ticketNumber: 2849,
          estateId: 'e-1',
          unitCode: 'B-12',
          technicianName: 'Budi Santoso',
          category: 'gangguan_listrik',
          area: 'listrik',
          location: 'Ruang Tamu',
          description: 'Stop kontak keluar percikan.',
          severity: 'tinggi',
          stage: 2,
          checklistAtap: false,
          checklistAir: false,
          checklistListrik: false,
          totalCost: 0,
          createdAt: DateTime.now(),
        );

        expect(base.canTechnicianStart, isFalse);
        final withBefore = base.copyWith(
          photoBeforeUrl: 'https://img/before.jpg',
        );
        expect(withBefore.canTechnicianStart, isTrue);

        final inProgress = withBefore.copyWith(stage: 3);
        expect(inProgress.canTechnicianFinish, isFalse);

        final withAfterOnly = inProgress.copyWith(
          photoAfterUrl: 'https://img/after.jpg',
          checklistAtap: true,
          checklistAir: true,
          checklistListrik: false,
        );
        expect(withAfterOnly.canTechnicianFinish, isFalse);

        final readyToFinish = withAfterOnly.copyWith(checklistListrik: true);
        expect(readyToFinish.canTechnicianFinish, isTrue);
      },
    );

    test(
      'ErrorMapper menerjemahkan kode RPC menjadi pesan Bahasa Indonesia',
      () {
        expect(
          ErrorMapper.mapMessage(Exception('RATE_LIMIT_EXCEEDED')),
          contains('3 laporan dalam 1 jam'),
        );
        expect(
          ErrorMapper.mapMessage(Exception('CANNOT_REPORT_OWN_UNIT')),
          contains('rumah milik sendiri'),
        );
        expect(
          ErrorMapper.mapMessage(Exception('CHECKLIST_INCOMPLETE')),
          contains('3 daftar pemeriksaan'),
        );
      },
    );

    test(
      'SafetyReport menandai Belum direspons setelah >5 mnt SOS / >30 mnt Pengamatan',
      () {
        final oldSos = SafetyReport(
          id: 's-1',
          reportNumber: 905,
          estateId: 'e-1',
          kind: 'sos',
          reportType: 'Kebakaran',
          targetLocation: 'B-12',
          description: '',
          isAnonymous: false,
          reporterDisplay: 'Unit B-12',
          priority: 'Kritis',
          stage: 0,
          handlerName: '',
          createdAt: DateTime.now().subtract(const Duration(minutes: 6)),
        );
        expect(oldSos.isLate, isTrue);
        expect(oldSos.nextStageLabel, 'Petugas menuju lokasi');

        final freshObs = SafetyReport(
          id: 's-2',
          reportNumber: 906,
          estateId: 'e-1',
          kind: 'observation',
          reportType: 'Orang asing mencurigakan',
          targetLocation: 'C-07',
          description: 'Terlihat memotret pagar.',
          isAnonymous: true,
          reporterDisplay: 'Anonim',
          priority: 'Normal',
          stage: 0,
          handlerName: '',
          createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
        );
        expect(freshObs.isLate, isFalse);
        expect(freshObs.reporterDisplay, 'Anonim');
      },
    );
  });

  group('Homeey Design System (DESIGN.md)', () {
    test('Token warna & input stroke-free sesuai DESIGN.md', () {
      const c = HomeeyColors.light;
      expect(c.primary, const Color(0xFF0F766E));
      expect(c.onPrimary, const Color(0xFFFFFFFF));
      expect(c.secondary, const Color(0xFF475569));
      expect(c.surface, const Color(0xFFFFFFFF));
      expect(c.ink, const Color(0xFF111827));
      expect(c.surfaceContainer, const Color(0xFFF1F5F4));
      expect(c.error, const Color(0xFFB91C1C));

      final theme = HomeeyTheme.build(HomeeyThemeMode.light);
      final inputBorder =
          theme.inputDecorationTheme.border as OutlineInputBorder;
      expect(inputBorder.borderSide, BorderSide.none);
      expect(theme.inputDecorationTheme.fillColor, const Color(0xFFF1F5F4));
    });

    testWidgets(
      'Komponen utama bebas stroke (kecuali tombol sekunder) dan aman pada font scale 1.3x',
      (tester) async {
        for (final mode in [HomeeyThemeMode.light, HomeeyThemeMode.dark]) {
          await tester.pumpWidget(
            MaterialApp(
              theme: HomeeyTheme.build(mode),
              home: MediaQuery(
                data: const MediaQueryData(
                  size: Size(360, 780),
                  textScaler: TextScaler.linear(1.3),
                ),
                child: Scaffold(
                  body: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Rapor Rumah'),
                            SizedBox(height: 8),
                            StatusChip(label: 'Baik', tone: StatusTone.ok),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      PrimaryCtaButton(
                        label: 'Kirim laporan',
                        onPressed: () {},
                      ),
                      const SizedBox(height: 12),
                      PrimaryCtaButton(
                        label: 'Pilih akun demo',
                        variant: CtaVariant.outlined,
                        onPressed: () {},
                      ),
                      const SizedBox(height: 12),
                      PrimaryCtaButton(
                        label: 'Butuh bantuan darurat (SOS)',
                        variant: CtaVariant.sos,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
          await tester.pump();
          expect(tester.takeException(), isNull);
        }
      },
    );

    testWidgets(
      'Seluruh 18 ilustrasi menu HomeeyMenuIcon ter-render rapi tanpa error',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: HomeeyTheme.build(HomeeyThemeMode.light),
            home: Scaffold(
              body: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: HomeeyMenuIconType.values
                    .map((t) => HomeeyMenuIcon(type: t, size: 36))
                    .toList(),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(find.byType(HomeeyMenuIcon), findsNWidgets(18));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'RaporSummaryCard 2x2 ter-render rapi di mode Terang & Gelap pada font scale 1.3x',
      (tester) async {
        const rapor = RaporRumah(
          unitCode: 'B-12',
          total: 76,
          band: 'Perlu Cek',
          atap: 84,
          dinding: 100,
          air: 55,
          listrik: 65,
        );
        for (final mode in [HomeeyThemeMode.light, HomeeyThemeMode.dark]) {
          await tester.pumpWidget(
            MaterialApp(
              theme: HomeeyTheme.build(mode),
              home: const MediaQuery(
                data: MediaQueryData(
                  size: Size(360, 780),
                  textScaler: TextScaler.linear(1.3),
                ),
                child: Scaffold(
                  body: SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: RaporSummaryCard(rapor: rapor, activeReportCount: 3),
                  ),
                ),
              ),
            ),
          );
          await tester.pump();
          expect(find.text('Atap'), findsOneWidget);
          expect(find.text('Dinding'), findsOneWidget);
          expect(find.text('Air'), findsOneWidget);
          expect(find.text('Listrik'), findsOneWidget);
          expect(find.text('Baik'), findsOneWidget);
          expect(find.text('Tindakan'), findsOneWidget);
          expect(find.text('Segera'), findsNWidgets(2));
          expect(tester.takeException(), isNull);
        }
      },
    );
  });

  group('WhatsApp Recap & Share Helper', () {
    test(
      'sanitizePhone dan URI builder memformat nomor & teks WA dengan aman',
      () {
        expect(
          WhatsappShareHelper.sanitizePhone('0812-3456-7890'),
          '6281234567890',
        );
        expect(
          WhatsappShareHelper.sanitizePhone('+62 812 0000 0001'),
          '6281200000001',
        );

        final openAny = WhatsappShareHelper.buildWebUri(message: 'Halo Homeey');
        expect(openAny.toString(), 'https://wa.me/?text=Halo%20Homeey');

        final toManager = WhatsappShareHelper.buildWebUri(
          message: 'Halo',
          phone: '081200000001',
        );
        expect(toManager.toString(), 'https://wa.me/6281200000001?text=Halo');

        final nativeUri = WhatsappShareHelper.buildNativeUri(
          message: 'Halo',
          phone: '081200000001',
        );
        expect(
          nativeUri.toString(),
          'whatsapp://send?phone=6281200000001&text=Halo',
        );
      },
    );

    test(
      'formatHouseRecap dan formatTicketRecap menghasilkan ringkasan bebas jargon',
      () {
        const rapor = RaporRumah(
          unitCode: 'B-12',
          total: 90,
          band: 'Baik',
          atap: 84,
          dinding: 100,
          air: 95,
          listrik: 75,
        );
        final ticket = Ticket(
          id: 't-1',
          ticketNumber: 2849,
          estateId: 'e-1',
          unitCode: 'B-12',
          technicianName: 'Budi Santoso',
          category: 'kebocoran_air',
          area: 'air',
          location: 'Dapur',
          description: 'Pipa bawah wastafel menetes.',
          severity: 'tinggi',
          stage: 3,
          checklistAtap: false,
          checklistAir: false,
          checklistListrik: false,
          totalCost: 0,
          createdAt: DateTime(2026, 12, 27, 9, 30),
        );

        final houseRecap = WhatsappShareHelper.formatHouseRecap(
          unitCode: 'B-12',
          rapor: rapor,
          warrantyEndDate: DateTime(2027, 11, 24),
          tickets: [ticket],
          generatedAt: DateTime(2026, 12, 27),
        );
        expect(houseRecap, contains('Rapor Rumah 90/100 (Baik)'));
        expect(houseRecap, contains('Blok B-12'));
        expect(houseRecap, contains('1 laporan yang sedang berjalan'));
        expect(houseRecap, isNot(contains('—')));
        expect(houseRecap, isNot(contains('--')));
        expect(houseRecap, isNot(contains('#')));
        expect(houseRecap, isNot(contains(':')));
        expect(houseRecap.toLowerCase(), isNot(contains('tiket')));

        final ticketRecap = WhatsappShareHelper.formatTicketRecap(ticket);
        expect(ticketRecap, contains('Laporan 2849'));
        expect(ticketRecap, contains('sedang diperbaiki'));
        expect(ticketRecap, contains('Budi Santoso'));
        expect(ticketRecap, isNot(contains('—')));
        expect(ticketRecap, isNot(contains('--')));
        expect(ticketRecap, isNot(contains('#')));
        expect(ticketRecap, isNot(contains(':')));
        expect(ticketRecap.toLowerCase(), isNot(contains('tiket')));

        final order = ServiceOrder(
          id: 'o-1',
          orderNumber: 4101,
          serviceCode: 'galon_gas',
          serviceName: 'Pesan Galon',
          optionLabel: 'Galon Air Mineral 19L',
          quantity: 2,
          unitLabel: 'galon',
          unitPrice: 22000,
          totalPrice: 44000,
          unitCode: 'B-12',
          scheduleSlot: 'Secepatnya',
          note: 'Titip di teras depan',
          status: 'diproses',
          createdAt: DateTime(2026, 12, 27, 19, 10),
        );
        final orderRecap = WhatsappShareHelper.formatServiceOrderRecap(order);
        expect(orderRecap, contains('Pesanan 4101'));
        expect(orderRecap, contains('Pesan Galon'));
        expect(orderRecap, contains('Rp 44.000'));
        expect(orderRecap, isNot(contains('—')));
        expect(orderRecap, isNot(contains('--')));
        expect(orderRecap, isNot(contains('#')));
        expect(orderRecap, isNot(contains(':')));
      },
    );
  });

  group('Akun Rumah Permanen, Serah Terima & Lupa Kata Sandi', () {
    test('Deteksi akun rumah kosong vs terisi bekerja dengan benar', () {
      const vacantHouse = UserProfile(
        id: 'u-vacant',
        estateId: 'e-1',
        username: 'rumah_a01',
        fullName: '',
        role: 'penghuni',
        unitCode: 'A-01',
        isResidentProfileComplete: false,
        isActive: true,
        consentSensor: false,
        consentDeveloperTech: true,
        consentWa: true,
      );
      expect(vacantHouse.needsResidentOnboarding, isTrue);

      const occupiedHouse = UserProfile(
        id: 'u-arif',
        estateId: 'e-1',
        username: 'arif',
        fullName: 'Arif Pratama',
        role: 'penghuni',
        unitCode: 'B-12',
        isResidentProfileComplete: true,
        isActive: true,
        consentSensor: false,
        consentDeveloperTech: true,
        consentWa: true,
      );
      expect(occupiedHouse.needsResidentOnboarding, isFalse);
    });

    test('ErrorMapper menerjemahkan error auth Supabase dengan jelas', () {
      expect(
        ErrorMapper.mapMessage(Exception('Email not confirmed')),
        contains('verifikasi'),
      );
      expect(
        ErrorMapper.mapMessage(
          Exception('Password should be at least 6 characters'),
        ),
        contains('minimal 6 karakter'),
      );
      expect(
        ErrorMapper.mapMessage(
          Exception('New password should be different from the old password'),
        ),
        contains('harus berbeda'),
      );
      expect(
        ErrorMapper.mapMessage(Exception('over_email_send_rate_limit')),
        contains('Terlalu sering'),
      );
      expect(
        ErrorMapper.mapMessage(Exception('Invalid login credentials')),
        contains('belum cocok'),
      );
    });

    testWidgets(
      'CompleteResidentProfilePage untuk akun rumah kosong ter-render rapi',
      (tester) async {
        const vacant = UserProfile(
          id: 'u-vacant',
          estateId: 'e-1',
          username: 'rumah_a01',
          fullName: '',
          role: 'penghuni',
          unitCode: 'A-01',
          isResidentProfileComplete: false,
          isActive: true,
          consentSensor: false,
          consentDeveloperTech: true,
          consentWa: true,
        );
        final repo = _FakeAuthRepository(initialProfile: vacant);
        final bloc = _createTestAuthBloc(repo);
        addTearDown(() async {
          await bloc.close();
          repo.dispose();
        });

        bloc.add(const AuthEvent.checkSession());
        await tester.pump();
        await tester.pump();

        await tester.pumpWidget(
          BlocProvider<AuthBloc>.value(
            value: bloc,
            child: MaterialApp(
              theme: HomeeyTheme.build(HomeeyThemeMode.light),
              home: const MediaQuery(
                data: MediaQueryData(
                  size: Size(360, 780),
                  textScaler: TextScaler.linear(1.2),
                ),
                child: CompleteResidentProfilePage(),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(find.text('Akun Blok A-01'), findsOneWidget);
        expect(find.text('Lengkapi data penghuni'), findsOneWidget);
        expect(find.text('Simpan dan mulai gunakan'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Serah terima rumah memperbarui penghuni aktif & menampilkan riwayat di Profil',
      (tester) async {
        const arif = UserProfile(
          id: 'u-arif',
          estateId: 'e-1',
          username: 'arif',
          fullName: 'Arif Pratama',
          role: 'penghuni',
          unitCode: 'B-12',
          phoneWa: '6281234567890',
          isResidentProfileComplete: true,
          isActive: true,
          consentSensor: false,
          consentDeveloperTech: true,
          consentWa: true,
        );
        final repo = _FakeAuthRepository(initialProfile: arif);
        final bloc = _createTestAuthBloc(repo);
        addTearDown(() async {
          await bloc.close();
          repo.dispose();
        });

        bloc.add(const AuthEvent.checkSession());
        await tester.pump();
        await tester.pump();

        // Render HouseHandoverPage
        await tester.pumpWidget(
          BlocProvider<AuthBloc>.value(
            value: bloc,
            child: MaterialApp(
              theme: HomeeyTheme.build(HomeeyThemeMode.light),
              home: const HouseHandoverPage(),
            ),
          ),
        );
        await tester.pump();
        expect(find.text('Serah terima rumah'), findsOneWidget);
        expect(find.text('Jual beli rumah'), findsOneWidget);

        // Perform handover to new owner
        bloc.add(
          const AuthEvent.houseHandoverSubmitted(
            newFullName: 'Hendra Wijaya',
            newResidentType: 'pemilik',
            newEmail: 'hendra@email.com',
            newPhoneWa: '081299998888',
            handoverNote: 'Jual beli rumah',
          ),
        );
        await tester.pumpAndSettle();

        expect(bloc.state.profile?.fullName, 'Hendra Wijaya');
        expect(bloc.state.occupantHistory.length, 2);

        // Render ResidentProfilePage and verify both current & previous occupants show
        final themeCubit = _FakeThemeCubit();
        addTearDown(themeCubit.close);

        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>.value(value: bloc),
              BlocProvider<ThemeCubit>.value(value: themeCubit),
            ],
            child: MaterialApp(
              theme: HomeeyTheme.build(HomeeyThemeMode.light),
              home: const Scaffold(body: ResidentProfilePage()),
            ),
          ),
        );
        await tester.pump();
        expect(find.text('Hendra Wijaya'), findsWidgets);
        expect(find.text('Arif Pratama'), findsOneWidget);
        expect(find.text('Aktif'), findsOneWidget);
        expect(find.text('Sebelumnya'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'SplashPage memainkan animasi logo Homeey lalu selesai dengan rapi',
      (tester) async {
        final repo = _FakeAuthRepository();
        final bloc = _createTestAuthBloc(repo);
        addTearDown(() async {
          await bloc.close();
          repo.dispose();
        });

        bloc.add(const AuthEvent.checkSession());
        await tester.pump();

        var finished = false;
        await tester.pumpWidget(
          BlocProvider<AuthBloc>.value(
            value: bloc,
            child: MaterialApp(
              theme: HomeeyTheme.build(HomeeyThemeMode.light),
              home: SplashPage(onFinished: () => finished = true),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 600));
        expect(find.byType(HomeeyLogoMark), findsOneWidget);
        expect(find.text('Homeey'), findsOneWidget);

        await tester.pumpAndSettle();
        expect(finished, isTrue);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Alur ForgotPasswordPage dan ResetPasswordPage ter-render rapi di Terang & Gelap',
      (tester) async {
        final repo = _FakeAuthRepository();
        final bloc = _createTestAuthBloc(repo);
        addTearDown(() async {
          await bloc.close();
          repo.dispose();
        });

        await tester.pumpWidget(
          BlocProvider<AuthBloc>.value(
            value: bloc,
            child: MaterialApp(
              theme: HomeeyTheme.build(HomeeyThemeMode.light),
              home: const ForgotPasswordPage(),
            ),
          ),
        );
        await tester.pump();
        expect(find.text('Atur ulang kata sandi'), findsOneWidget);

        bloc.add(const AuthEvent.passwordResetRequested('juri@example.com'));
        await tester.pumpAndSettle();
        expect(find.text('Tautan sudah dikirim'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(
          BlocProvider<AuthBloc>.value(
            value: bloc,
            child: MaterialApp(
              theme: HomeeyTheme.build(HomeeyThemeMode.dark),
              home: const ResetPasswordPage(),
            ),
          ),
        );
        await tester.pump();
        expect(find.text('Buat kata sandi baru'), findsOneWidget);
        expect(find.text('Simpan kata sandi baru'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
