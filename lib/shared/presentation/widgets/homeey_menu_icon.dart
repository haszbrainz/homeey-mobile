import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Menu illustration catalog (excludes navbar, settings, and profile chrome).
/// Styled with flat, stroke-free rounded silhouettes and crisp 2-tone split
/// shading anchored on Homeey's teal-green primary (`#0F766E`).
enum HomeeyMenuIconType {
  kebocoranAir,
  kerusakanBangunan,
  gangguanListrik,
  kelembapanJamur,
  drainaseGenangan,
  lainnya,
  garansi,
  jadwal,
  kawasan,
  whatsapp,
  teknisi,
  cuaca,
  galon,
  laundry,
  bersihRumah,
  servisAc,
  taman,
  cuciKendaraan,
}

class HomeeyMenuIcon extends StatelessWidget {
  const HomeeyMenuIcon({super.key, required this.type, this.size = 36});

  factory HomeeyMenuIcon.forCategory(
    String categoryCode, {
    Key? key,
    double size = 36,
  }) {
    final type = switch (categoryCode) {
      'kebocoran_air' => HomeeyMenuIconType.kebocoranAir,
      'kerusakan_bangunan' => HomeeyMenuIconType.kerusakanBangunan,
      'gangguan_listrik' => HomeeyMenuIconType.gangguanListrik,
      'kelembapan_jamur' => HomeeyMenuIconType.kelembapanJamur,
      'drainase_genangan' => HomeeyMenuIconType.drainaseGenangan,
      _ => HomeeyMenuIconType.lainnya,
    };
    return HomeeyMenuIcon(key: key, type: type, size: size);
  }

  factory HomeeyMenuIcon.forService(
    String serviceCode, {
    Key? key,
    double size = 36,
  }) {
    final type = switch (serviceCode) {
      'galon_gas' => HomeeyMenuIconType.galon,
      'laundry' => HomeeyMenuIconType.laundry,
      'bersih_rumah' => HomeeyMenuIconType.bersihRumah,
      'servis_ac' => HomeeyMenuIconType.servisAc,
      'taman_rumput' => HomeeyMenuIconType.taman,
      'cuci_kendaraan' => HomeeyMenuIconType.cuciKendaraan,
      _ => HomeeyMenuIconType.lainnya,
    };
    return HomeeyMenuIcon(key: key, type: type, size: size);
  }

  final HomeeyMenuIconType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _HomeeyMenuIconPainter(type: type)),
    );
  }
}

class _HomeeyMenuIconPainter extends CustomPainter {
  const _HomeeyMenuIconPainter({required this.type});

  final HomeeyMenuIconType type;

  // Unified Homeey green-base flat duotone palette (zero strokes!)
  static const Color _greenLit = Color(0xFF14B8A6);
  static const Color _greenShade = Color(0xFF0F766E);
  static const Color _greenDeep = Color(0xFF134E4A);
  static const Color _mintLit = Color(0xFF99F6E4);
  static const Color _mintShade = Color(0xFF5EEAD4);
  static const Color _mintSoft = Color(0xFFCCFBF1);
  static const Color _amberLit = Color(0xFFFDE047);
  static const Color _amberShade = Color(0xFFF59E0B);
  static const Color _inkDot = Color(0xFF1E293B);
  static const Color _white = Color(0xFFFFFFFF);

  Paint _fill(Color c) => Paint()
    ..color = c
    ..style = PaintingStyle.fill
    ..isAntiAlias = true;

  /// Paints [path] with a crisp 2-tone vertical split at [splitX] (in 0..48 artboard coords).
  void _drawSplitVertical(
    Canvas canvas,
    Path path, {
    required double splitX,
    required Color leftColor,
    required Color rightColor,
  }) {
    canvas.drawPath(path, _fill(leftColor));
    canvas.save();
    canvas.clipPath(path);
    canvas.drawRect(Rect.fromLTRB(splitX, -4, 52, 52), _fill(rightColor));
    canvas.restore();
  }

  /// Paints [path] with a crisp 2-tone diagonal split (top-left lit, bottom-right shaded).
  void _drawSplitDiagonal(
    Canvas canvas,
    Path path, {
    required Offset p1,
    required Offset p2,
    required Color litColor,
    required Color shadeColor,
  }) {
    canvas.drawPath(path, _fill(litColor));
    canvas.save();
    canvas.clipPath(path);
    final shadeHalf = Path()
      ..moveTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy)
      ..lineTo(60, 60)
      ..lineTo(-12, 60)
      ..close();
    canvas.drawPath(shadeHalf, _fill(shadeColor));
    canvas.restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 48.0, size.height / 48.0);

    switch (type) {
      case HomeeyMenuIconType.kebocoranAir:
        _paintKebocoranAir(canvas);
      case HomeeyMenuIconType.kerusakanBangunan:
        _paintKerusakanBangunan(canvas);
      case HomeeyMenuIconType.gangguanListrik:
        _paintGangguanListrik(canvas);
      case HomeeyMenuIconType.kelembapanJamur:
        _paintKelembapanJamur(canvas);
      case HomeeyMenuIconType.drainaseGenangan:
        _paintDrainaseGenangan(canvas);
      case HomeeyMenuIconType.lainnya:
        _paintLainnya(canvas);
      case HomeeyMenuIconType.garansi:
        _paintGaransi(canvas);
      case HomeeyMenuIconType.jadwal:
        _paintJadwal(canvas);
      case HomeeyMenuIconType.kawasan:
        _paintKawasan(canvas);
      case HomeeyMenuIconType.whatsapp:
        _paintWhatsapp(canvas);
      case HomeeyMenuIconType.teknisi:
        _paintTeknisi(canvas);
      case HomeeyMenuIconType.cuaca:
        _paintCuaca(canvas);
      case HomeeyMenuIconType.galon:
        _paintGalon(canvas);
      case HomeeyMenuIconType.laundry:
        _paintLaundry(canvas);
      case HomeeyMenuIconType.bersihRumah:
        _paintBersihRumah(canvas);
      case HomeeyMenuIconType.servisAc:
        _paintServisAc(canvas);
      case HomeeyMenuIconType.taman:
        _paintTaman(canvas);
      case HomeeyMenuIconType.cuciKendaraan:
        _paintCuciKendaraan(canvas);
    }

    canvas.restore();
  }

  // 1. Kebocoran Air: bold split-shade teardrop + companion mint droplet + glossy highlight
  void _paintKebocoranAir(Canvas canvas) {
    final mainDrop = Path()
      ..moveTo(21, 5)
      ..cubicTo(21, 5, 35, 19.5, 35, 29.5)
      ..cubicTo(35, 37.8, 28.7, 43.5, 21, 43.5)
      ..cubicTo(13.3, 43.5, 7, 37.8, 7, 29.5)
      ..cubicTo(7, 19.5, 21, 5, 21, 5)
      ..close();

    _drawSplitVertical(
      canvas,
      mainDrop,
      splitX: 21,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Glossy soft crescent inside left belly
    final shine = Path()
      ..moveTo(14.5, 27.5)
      ..cubicTo(13.2, 31.2, 14.4, 34.8, 17.6, 36.2)
      ..cubicTo(16.1, 33.4, 15.8, 30.2, 16.9, 27.4)
      ..close();
    canvas.drawPath(shine, _fill(_mintSoft));

    // Small companion mint droplet on upper-right
    final smallDrop = Path()
      ..moveTo(37.5, 10)
      ..cubicTo(37.5, 10, 43, 15.8, 43, 19.4)
      ..cubicTo(43, 22.6, 40.5, 25, 37.5, 25)
      ..cubicTo(34.5, 25, 32, 22.6, 32, 19.4)
      ..cubicTo(32, 15.8, 37.5, 10, 37.5, 10)
      ..close();
    _drawSplitVertical(
      canvas,
      smallDrop,
      splitX: 37.5,
      leftColor: _mintLit,
      rightColor: _mintShade,
    );
  }

  // 2. Kerusakan Bangunan: split-shade brick wall block + warm amber repair badge
  void _paintKerusakanBangunan(Canvas canvas) {
    // 3 rows of clean rounded bricks (left lit green, right shaded green)
    void brick(double l, double t, double r, double b, Color c) {
      canvas.drawRRect(
        RRect.fromLTRBR(l, t, r, b, const Radius.circular(3.5)),
        _fill(c),
      );
    }

    // Bottom row
    brick(5, 31, 22.5, 41, _greenLit);
    brick(25, 31, 43, 41, _greenShade);
    // Middle row (staggered)
    brick(5, 19, 14.5, 28.5, _greenLit);
    brick(17, 19, 32.5, 28.5, _greenLit);
    brick(35, 19, 43, 28.5, _greenShade);
    // Split middle brick cleanly at x=24
    final midBrick = Path()
      ..addRRect(
        RRect.fromLTRBR(17, 19, 32.5, 28.5, const Radius.circular(3.5)),
      );
    _drawSplitVertical(
      canvas,
      midBrick,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );
    // Top row
    brick(5, 7, 22.5, 16.5, _mintShade);

    // Warm amber alert/repair bubble top-right (echoing reference's playful pop)
    final badge = Path()
      ..addOval(Rect.fromCircle(center: const Offset(35.5, 12.5), radius: 8.5));
    _drawSplitVertical(
      canvas,
      badge,
      splitX: 35.5,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );
    // Crisp exclamation mark inside amber circle
    canvas.drawRRect(
      RRect.fromLTRBR(34.2, 8.2, 36.8, 13.4, const Radius.circular(1.3)),
      _fill(_greenDeep),
    );
    canvas.drawCircle(const Offset(35.5, 16.0), 1.4, _fill(_greenDeep));
  }

  // 3. Gangguan Listrik: split-shade green rounded badge + bold split-shade amber lightning bolt
  void _paintGangguanListrik(Canvas canvas) {
    final backBadge = Path()
      ..addRRect(RRect.fromLTRBR(6, 7, 42, 43, const Radius.circular(14)));
    _drawSplitVertical(
      canvas,
      backBadge,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    final bolt = Path()
      ..moveTo(27.5, 10)
      ..lineTo(14.5, 26.2)
      ..lineTo(23.0, 26.2)
      ..lineTo(20.5, 39.5)
      ..lineTo(34.5, 22.0)
      ..lineTo(25.6, 22.0)
      ..close();

    _drawSplitVertical(
      canvas,
      bolt,
      splitX: 24,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );
  }

  // 4. Kelembapan & Jamur: plump split-shade teal cloud + soft mint moisture drops
  void _paintKelembapanJamur(Canvas canvas) {
    final cloud = Path()
      ..addRRect(RRect.fromLTRBR(6, 17, 42, 31, const Radius.circular(7)))
      ..addOval(Rect.fromCircle(center: const Offset(17, 17.5), radius: 8.5))
      ..addOval(Rect.fromCircle(center: const Offset(28.5, 15.5), radius: 10.5))
      ..addOval(Rect.fromCircle(center: const Offset(36.5, 22.5), radius: 6.5));

    _drawSplitVertical(
      canvas,
      cloud,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // 3 rounded vertical moisture capsules underneath
    void drop(double cx, double top, Color c) {
      canvas.drawRRect(
        RRect.fromLTRBR(
          cx - 2.3,
          top,
          cx + 2.3,
          top + 8.5,
          const Radius.circular(2.3),
        ),
        _fill(c),
      );
    }

    drop(15, 34, _mintShade);
    drop(24, 36, _greenLit);
    drop(33, 34, _greenShade);
  }

  // 5. Drainase & Genangan: rounded teal-green pipe outlet + layered smooth waves
  void _paintDrainaseGenangan(Canvas canvas) {
    // Upper rounded water bowl / basin semicircle or pipe collar
    final topWave = Path()
      ..moveTo(5, 18)
      ..cubicTo(11, 12, 18, 12, 24, 18)
      ..cubicTo(30, 24, 37, 24, 43, 18)
      ..lineTo(43, 25)
      ..cubicTo(37, 31, 30, 31, 24, 25)
      ..cubicTo(18, 19, 11, 19, 5, 25)
      ..close();

    _drawSplitVertical(
      canvas,
      topWave,
      splitX: 24,
      leftColor: _mintLit,
      rightColor: _mintShade,
    );

    final bottomWave = Path()
      ..moveTo(5, 30)
      ..cubicTo(11, 24, 18, 24, 24, 30)
      ..cubicTo(30, 36, 37, 36, 43, 30)
      ..lineTo(43, 38)
      ..cubicTo(37, 43, 30, 43, 24, 38)
      ..cubicTo(18, 33, 11, 33, 5, 38)
      ..close();

    _drawSplitVertical(
      canvas,
      bottomWave,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Small rising amber-mint water bubble dots above
    canvas.drawCircle(const Offset(16, 10.5), 3.2, _fill(_greenLit));
    canvas.drawCircle(const Offset(25.5, 8.5), 2.3, _fill(_mintShade));
    canvas.drawCircle(const Offset(34, 12.0), 2.8, _fill(_greenShade));
  }

  // 6. Lainnya: friendly rounded 2x2 tile / bubble + 3 dots (direct nod to reference!)
  void _paintLainnya(Canvas canvas) {
    final baseTile = Path()
      ..addRRect(RRect.fromLTRBR(5, 11, 35, 41, const Radius.circular(10)));
    _drawSplitVertical(
      canvas,
      baseTile,
      splitX: 20,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Subtle mint accent bars inside base tile
    canvas.drawRRect(
      RRect.fromLTRBR(11, 27, 24, 30.5, const Radius.circular(1.75)),
      _fill(_mintSoft),
    );
    canvas.drawRRect(
      RRect.fromLTRBR(11, 33, 20, 36.5, const Radius.circular(1.75)),
      _fill(_mintLit),
    );

    // Floating warm amber pill on top-right with 3 crisp dark dots
    final pill = Path()
      ..addRRect(RRect.fromLTRBR(19, 6, 44, 23, const Radius.circular(8.5)));
    _drawSplitVertical(
      canvas,
      pill,
      splitX: 31.5,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );

    canvas.drawCircle(const Offset(26.0, 14.5), 2.0, _fill(_inkDot));
    canvas.drawCircle(const Offset(31.5, 14.5), 2.0, _fill(_inkDot));
    canvas.drawCircle(const Offset(37.0, 14.5), 2.0, _fill(_inkDot));
  }

  // 7. Garansi Rumah: bold split-shade green shield + crisp warm/white check badge
  void _paintGaransi(Canvas canvas) {
    final shield = Path()
      ..moveTo(24, 4.5)
      ..lineTo(40, 10.5)
      ..cubicTo(41, 10.9, 41.5, 11.8, 41.5, 13.0)
      ..lineTo(41.5, 23.5)
      ..cubicTo(41.5, 33.8, 33.8, 40.5, 25.0, 43.5)
      ..cubicTo(24.3, 43.8, 23.7, 43.8, 23.0, 43.5)
      ..cubicTo(14.2, 40.5, 6.5, 33.8, 6.5, 23.5)
      ..lineTo(6.5, 13.0)
      ..cubicTo(6.5, 11.8, 7.0, 10.9, 8.0, 10.5)
      ..close();

    _drawSplitVertical(
      canvas,
      shield,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Warm yellow inner circle badge
    final medal = Path()
      ..addOval(Rect.fromCircle(center: const Offset(24, 24), radius: 10.5));
    _drawSplitVertical(
      canvas,
      medal,
      splitX: 24,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );

    // Bold rounded check mark inside medal
    final check = Path()
      ..moveTo(19.0, 24.3)
      ..lineTo(22.4, 27.7)
      ..lineTo(29.3, 20.6);
    canvas.drawPath(
      check,
      Paint()
        ..color = _greenDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  // 8. Jadwal Perawatan: clean split-shade calendar with green header & amber highlight day
  void _paintJadwal(Canvas canvas) {
    final body = Path()
      ..addRRect(RRect.fromLTRBR(6, 11, 42, 42, const Radius.circular(9)));
    _drawSplitVertical(
      canvas,
      body,
      splitX: 24,
      leftColor: _mintSoft,
      rightColor: _mintLit,
    );

    final header = Path()
      ..addRRect(
        RRect.fromLTRBAndCorners(
          6,
          11,
          42,
          21,
          topLeft: const Radius.circular(9),
          topRight: const Radius.circular(9),
        ),
      );
    _drawSplitVertical(
      canvas,
      header,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Twin calendar binder tabs
    canvas.drawRRect(
      RRect.fromLTRBR(14, 6, 18.5, 14.5, const Radius.circular(2.2)),
      _fill(_greenDeep),
    );
    canvas.drawRRect(
      RRect.fromLTRBR(29.5, 6, 34, 14.5, const Radius.circular(2.2)),
      _fill(_greenDeep),
    );

    // Calendar date tiles
    canvas.drawRRect(
      RRect.fromLTRBR(11.5, 25, 18, 30.5, const Radius.circular(2)),
      _fill(_greenLit),
    );
    canvas.drawRRect(
      RRect.fromLTRBR(20.8, 25, 27.3, 30.5, const Radius.circular(2)),
      _fill(_greenShade),
    );
    canvas.drawRRect(
      RRect.fromLTRBR(11.5, 33, 18, 38.5, const Radius.circular(2)),
      _fill(_mintShade),
    );
    // Highlighted scheduled day in warm amber
    final dayDot = Path()
      ..addRRect(
        RRect.fromLTRBR(29.5, 25, 37, 38.5, const Radius.circular(3.5)),
      );
    _drawSplitVertical(
      canvas,
      dayDot,
      splitX: 33.2,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );
  }

  // 9. Kawasan / Pengumuman: playful split-shade green megaphone + amber sound bell
  void _paintKawasan(Canvas canvas) {
    // Handle
    canvas.drawRRect(
      RRect.fromLTRBR(12, 27, 18.5, 41, const Radius.circular(3.2)),
      _fill(_greenDeep),
    );

    // Megaphone cone
    final cone = Path()
      ..moveTo(8, 18.5)
      ..lineTo(33, 9.5)
      ..cubicTo(35.2, 8.8, 37, 10.2, 37, 12.5)
      ..lineTo(37, 33.5)
      ..cubicTo(37, 35.8, 35.2, 37.2, 33, 36.5)
      ..lineTo(8, 27.5)
      ..cubicTo(6.2, 26.8, 5.5, 25.2, 5.5, 23)
      ..cubicTo(5.5, 20.8, 6.2, 19.2, 8, 18.5)
      ..close();

    _drawSplitDiagonal(
      canvas,
      cone,
      p1: const Offset(6, 23),
      p2: const Offset(39, 23),
      litColor: _greenLit,
      shadeColor: _greenShade,
    );

    // Warm amber sound rim / mouth cap
    final mouth = Path()
      ..addRRect(
        RRect.fromLTRBR(33.5, 9.5, 39, 36.5, const Radius.circular(2.75)),
      );
    _drawSplitDiagonal(
      canvas,
      mouth,
      p1: const Offset(33, 23),
      p2: const Offset(40, 23),
      litColor: _amberLit,
      shadeColor: _amberShade,
    );

    // Playful sound waves on right
    canvas.drawRRect(
      RRect.fromLTRBR(41, 14, 44.5, 17.5, const Radius.circular(1.75)),
      _fill(_amberShade),
    );
    canvas.drawRRect(
      RRect.fromLTRBR(41, 21.2, 45.5, 24.8, const Radius.circular(1.8)),
      _fill(_greenLit),
    );
    canvas.drawRRect(
      RRect.fromLTRBR(41, 28.5, 44.5, 32, const Radius.circular(1.75)),
      _fill(_amberShade),
    );
  }

  // 10. WhatsApp / Chat: DIRECT TRIBUTE to user's uploaded reference image in Homeey green!
  // Rounded green split-shade phone handset + floating warm amber split-shade speech bubble with 3 dots
  void _paintWhatsapp(Canvas canvas) {
    // Handset silhouette (bottom-left sweeping curve, matching the exact reference gesture)
    final handset = Path()
      ..moveTo(9.5, 11.5)
      ..lineTo(14.5, 11.5)
      ..cubicTo(16.0, 11.5, 17.0, 12.4, 17.5, 13.8)
      ..lineTo(19.0, 18.2)
      ..cubicTo(19.4, 19.4, 19.0, 20.6, 18.0, 21.4)
      ..lineTo(15.6, 23.4)
      ..cubicTo(17.5, 27.6, 20.6, 30.8, 24.8, 32.7)
      ..lineTo(26.8, 30.3)
      ..cubicTo(27.6, 29.3, 28.8, 28.9, 30.0, 29.3)
      ..lineTo(34.4, 30.8)
      ..cubicTo(35.8, 31.3, 36.7, 32.3, 36.7, 33.8)
      ..lineTo(36.7, 38.8)
      ..cubicTo(36.7, 41.2, 34.7, 43.0, 32.3, 42.8)
      ..cubicTo(17.4, 41.4, 6.8, 30.8, 5.4, 15.9)
      ..cubicTo(5.2, 13.5, 7.0, 11.5, 9.5, 11.5)
      ..close();

    _drawSplitDiagonal(
      canvas,
      handset,
      p1: const Offset(10, 36),
      p2: const Offset(28, 22),
      litColor: _greenLit,
      shadeColor: _greenShade,
    );

    // Floating warm amber speech bubble top-right (vertical 50/50 split + tail + 3 dark dots!)
    final bubble = Path()
      ..addRRect(RRect.fromLTRBR(19, 5.5, 44.5, 23.5, const Radius.circular(9)))
      ..moveTo(26.5, 21.5)
      ..lineTo(26.5, 27.2)
      ..cubicTo(26.5, 28.4, 27.9, 29.0, 28.8, 28.1)
      ..lineTo(33.5, 23.0)
      ..close();

    _drawSplitVertical(
      canvas,
      bubble,
      splitX: 31.8,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );

    // 3 bold dots centered inside bubble
    canvas.drawCircle(const Offset(26.3, 14.5), 2.1, _fill(_inkDot));
    canvas.drawCircle(const Offset(31.8, 14.5), 2.1, _fill(_inkDot));
    canvas.drawCircle(const Offset(37.3, 14.5), 2.1, _fill(_inkDot));
  }

  // 11. Teknisi: split-shade green safety hard hat + warm amber center rib
  void _paintTeknisi(Canvas canvas) {
    final dome = Path()
      ..moveTo(8, 31)
      ..cubicTo(8, 19.5, 15, 12, 24, 12)
      ..cubicTo(33, 12, 40, 19.5, 40, 31)
      ..close();

    _drawSplitVertical(
      canvas,
      dome,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Amber top crest rib
    final crest = Path()
      ..addRRect(
        RRect.fromLTRBR(20.5, 8.5, 27.5, 27, const Radius.circular(3.5)),
      );
    _drawSplitVertical(
      canvas,
      crest,
      splitX: 24,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );

    // Visor brim
    final brim = Path()
      ..addRRect(
        RRect.fromLTRBR(5, 29.5, 43, 36.5, const Radius.circular(3.5)),
      );
    _drawSplitVertical(
      canvas,
      brim,
      splitX: 24,
      leftColor: _greenDeep,
      rightColor: _inkDot,
    );
  }

  // 12. Cuaca / Pengumuman Cerah: warm amber split-shade sun with green-mint rays
  void _paintCuaca(Canvas canvas) {
    // 8 rounded pill rays around center
    for (var i = 0; i < 8; i++) {
      final angle = i * math.pi / 4;
      canvas.save();
      canvas.translate(24, 24);
      canvas.rotate(angle);
      canvas.drawRRect(
        RRect.fromLTRBR(-2.1, -21, 2.1, -15, const Radius.circular(2.1)),
        _fill(i.isEven ? _greenLit : _mintShade),
      );
      canvas.restore();
    }

    final sun = Path()
      ..addOval(Rect.fromCircle(center: const Offset(24, 24), radius: 11.5));
    _drawSplitVertical(
      canvas,
      sun,
      splitX: 24,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );

    // Soft bright crescent highlight
    canvas.drawCircle(const Offset(20.5, 20.5), 2.5, _fill(_white));
  }

  // 13. Pesan Galon: rounded teal-green 19L gallon bottle + amber seal cap + glossy drop
  void _paintGalon(Canvas canvas) {
    // Neck collar
    final neck = Path()
      ..addRRect(
        RRect.fromLTRBR(19.5, 9, 28.5, 14.5, const Radius.circular(2.5)),
      );
    _drawSplitVertical(
      canvas,
      neck,
      splitX: 24,
      leftColor: _mintLit,
      rightColor: _mintShade,
    );

    // Warm amber cap on top
    final cap = Path()
      ..addRRect(
        RRect.fromLTRBR(18.5, 5, 29.5, 10, const Radius.circular(2.5)),
      );
    _drawSplitVertical(
      canvas,
      cap,
      splitX: 24,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );

    // Main rounded gallon body
    final body = Path()
      ..moveTo(18.5, 14)
      ..lineTo(29.5, 14)
      ..cubicTo(35.5, 14.8, 38, 18.8, 38, 24.5)
      ..lineTo(38, 37.5)
      ..cubicTo(38, 41.2, 35.2, 43.5, 31.5, 43.5)
      ..lineTo(16.5, 43.5)
      ..cubicTo(12.8, 43.5, 10, 41.2, 10, 37.5)
      ..lineTo(10, 24.5)
      ..cubicTo(10, 18.8, 12.5, 14.8, 18.5, 14)
      ..close();
    _drawSplitVertical(
      canvas,
      body,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Horizontal water band & rib accent
    final band = Path()
      ..addRRect(
        RRect.fromLTRBR(12.5, 25, 35.5, 33.5, const Radius.circular(4)),
      );
    _drawSplitVertical(
      canvas,
      band,
      splitX: 24,
      leftColor: _mintSoft,
      rightColor: _mintLit,
    );

    // Tiny droplet inside band
    final drop = Path()
      ..moveTo(24, 26.4)
      ..cubicTo(24, 26.4, 26.8, 29.2, 26.8, 30.6)
      ..cubicTo(26.8, 32.1, 25.5, 33.0, 24, 33.0)
      ..cubicTo(22.5, 33.0, 21.2, 32.1, 21.2, 30.6)
      ..cubicTo(21.2, 29.2, 24, 26.4, 24, 26.4)
      ..close();
    canvas.drawPath(drop, _fill(_greenShade));
  }

  // 14. Laundry: friendly split-shade washer cabinet + swirling mint drum + amber dial
  void _paintLaundry(Canvas canvas) {
    final machine = Path()
      ..addRRect(RRect.fromLTRBR(7, 5.5, 41, 42.5, const Radius.circular(8.5)));
    _drawSplitVertical(
      canvas,
      machine,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Top control strip
    final strip = Path()
      ..addRRect(
        RRect.fromLTRBAndCorners(
          7,
          5.5,
          41,
          14,
          topLeft: const Radius.circular(8.5),
          topRight: const Radius.circular(8.5),
        ),
      );
    _drawSplitVertical(
      canvas,
      strip,
      splitX: 24,
      leftColor: _mintLit,
      rightColor: _mintShade,
    );

    // Detergent tray & amber dial
    canvas.drawRRect(
      RRect.fromLTRBR(11, 8.2, 21, 11.4, const Radius.circular(1.6)),
      _fill(_greenDeep),
    );
    canvas.drawCircle(const Offset(35, 9.8), 2.3, _fill(_amberShade));
    canvas.drawCircle(const Offset(29, 9.8), 1.6, _fill(_greenDeep));

    // Outer drum ring
    canvas.drawCircle(const Offset(24, 28), 10.5, _fill(_greenDeep));
    // Inner drum glass
    final drum = Path()
      ..addOval(Rect.fromCircle(center: const Offset(24, 28), radius: 7.5));
    _drawSplitVertical(
      canvas,
      drum,
      splitX: 24,
      leftColor: _mintSoft,
      rightColor: _mintLit,
    );

    // Swirling water wave in lower half of drum
    canvas.save();
    canvas.clipPath(drum);
    final wave = Path()
      ..moveTo(15, 28)
      ..cubicTo(19, 25.5, 22, 30.5, 26, 28.5)
      ..cubicTo(29, 27, 31.5, 28.5, 33, 28)
      ..lineTo(33, 37)
      ..lineTo(15, 37)
      ..close();
    _drawSplitVertical(
      canvas,
      wave,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );
    canvas.restore();
  }

  // 15. Bersih Rumah: split-shade green spray bottle + warm amber sparkle stars
  void _paintBersihRumah(Canvas canvas) {
    // Nozzle trigger head
    final head = Path()
      ..addRRect(RRect.fromLTRBR(13, 6.5, 29, 12.5, const Radius.circular(3)));
    _drawSplitVertical(
      canvas,
      head,
      splitX: 21,
      leftColor: _greenDeep,
      rightColor: _inkDot,
    );
    // Trigger lever
    canvas.drawRRect(
      RRect.fromLTRBR(26, 11, 31.5, 16.5, const Radius.circular(2)),
      _fill(_amberShade),
    );

    // Bottle neck
    canvas.drawRRect(
      RRect.fromLTRBR(17.5, 12, 24.5, 17, const Radius.circular(2)),
      _fill(_mintShade),
    );

    // Rounded bottle body
    final bottle = Path()
      ..moveTo(16.5, 16.5)
      ..lineTo(25.5, 16.5)
      ..cubicTo(30.5, 18.5, 32, 23, 32, 28.5)
      ..lineTo(32, 38.5)
      ..cubicTo(32, 41.5, 29.8, 43.5, 26.8, 43.5)
      ..lineTo(15.2, 43.5)
      ..cubicTo(12.2, 43.5, 10, 41.5, 10, 38.5)
      ..lineTo(10, 28.5)
      ..cubicTo(10, 23, 11.5, 18.5, 16.5, 16.5)
      ..close();
    _drawSplitVertical(
      canvas,
      bottle,
      splitX: 21,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Clean label patch
    final label = Path()
      ..addRRect(RRect.fromLTRBR(13.5, 25, 28.5, 36, const Radius.circular(4)));
    _drawSplitVertical(
      canvas,
      label,
      splitX: 21,
      leftColor: _mintSoft,
      rightColor: _mintLit,
    );

    // Playful warm amber 4-point sparkle top-right
    Path star(double cx, double cy, double r) {
      final inner = r * 0.34;
      return Path()
        ..moveTo(cx, cy - r)
        ..quadraticBezierTo(cx + inner, cy - inner, cx + r, cy)
        ..quadraticBezierTo(cx + inner, cy + inner, cx, cy + r)
        ..quadraticBezierTo(cx - inner, cy + inner, cx - r, cy)
        ..quadraticBezierTo(cx - inner, cy - inner, cx, cy - r)
        ..close();
    }

    _drawSplitVertical(
      canvas,
      star(37.5, 14, 6.2),
      splitX: 37.5,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );
    canvas.drawPath(star(39, 25.5, 3.6), _fill(_mintShade));
  }

  // 16. Servis AC: split-shade indoor AC unit + mint airflow waves + amber power dot
  void _paintServisAc(Canvas canvas) {
    final unit = Path()
      ..addRRect(RRect.fromLTRBR(5, 8.5, 43, 27.5, const Radius.circular(7)));
    _drawSplitVertical(
      canvas,
      unit,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Vent slot bar
    canvas.drawRRect(
      RRect.fromLTRBR(9.5, 20.5, 38.5, 24.5, const Radius.circular(2)),
      _fill(_greenDeep),
    );
    // Amber LED indicator dot
    canvas.drawCircle(const Offset(36.5, 14), 2.2, _fill(_amberLit));
    // Subtle left grille line
    canvas.drawRRect(
      RRect.fromLTRBR(10, 12.8, 22, 15.2, const Radius.circular(1.2)),
      _fill(_mintSoft),
    );

    // 3 cool breeze capsules flowing down
    void breeze(double x, double top, Color c) {
      canvas.drawRRect(
        RRect.fromLTRBR(x - 2, top, x + 2, top + 9.5, const Radius.circular(2)),
        _fill(c),
      );
    }

    breeze(14.5, 31.5, _mintLit);
    breeze(24, 33.5, _greenLit);
    breeze(33.5, 31.5, _mintShade);
  }

  // 17. Taman & Rumput: lush split-shade green foliage + warm amber garden pot
  void _paintTaman(Canvas canvas) {
    // Center tall leaf
    final centerLeaf = Path()
      ..moveTo(24, 5.5)
      ..cubicTo(31, 10, 32.5, 19.5, 24, 27.5)
      ..cubicTo(15.5, 19.5, 17, 10, 24, 5.5)
      ..close();
    _drawSplitVertical(
      canvas,
      centerLeaf,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Left soft mint leaf
    final leftLeaf = Path()
      ..moveTo(8, 15.5)
      ..cubicTo(14.5, 14, 21, 18.5, 22.5, 27)
      ..cubicTo(14, 27.5, 9, 22.5, 8, 15.5)
      ..close();
    canvas.drawPath(leftLeaf, _fill(_mintShade));

    // Right deeper teal leaf
    final rightLeaf = Path()
      ..moveTo(40, 15.5)
      ..cubicTo(39, 22.5, 34, 27.5, 25.5, 27)
      ..cubicTo(27, 18.5, 33.5, 14, 40, 15.5)
      ..close();
    canvas.drawPath(rightLeaf, _fill(_greenDeep));

    // Warm amber garden pot body
    final pot = Path()
      ..moveTo(13, 30)
      ..lineTo(35, 30)
      ..lineTo(32.5, 41.5)
      ..cubicTo(32.1, 42.8, 31.0, 43.5, 29.6, 43.5)
      ..lineTo(18.4, 43.5)
      ..cubicTo(17.0, 43.5, 15.9, 42.8, 15.5, 41.5)
      ..close();
    _drawSplitVertical(
      canvas,
      pot,
      splitX: 24,
      leftColor: _amberLit,
      rightColor: _amberShade,
    );

    // Pot rim
    final rim = Path()
      ..addRRect(
        RRect.fromLTRBR(11, 26.5, 37, 31.5, const Radius.circular(2.5)),
      );
    _drawSplitVertical(
      canvas,
      rim,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );
  }

  // 18. Cuci Kendaraan: rounded split-shade green car + mint foam bubbles + amber headlights
  void _paintCuciKendaraan(Canvas canvas) {
    // Bubble pops floating above car roof
    canvas.drawCircle(const Offset(13.5, 11.5), 3.6, _fill(_mintLit));
    canvas.drawCircle(const Offset(21, 8.5), 2.5, _fill(_mintShade));
    canvas.drawCircle(const Offset(35.5, 10.5), 3.2, _fill(_amberLit));

    // Car cabin roof
    final cabin = Path()
      ..moveTo(13, 22)
      ..lineTo(16.5, 14.5)
      ..cubicTo(17.2, 13.2, 18.5, 12.5, 20, 12.5)
      ..lineTo(28, 12.5)
      ..cubicTo(29.5, 12.5, 30.8, 13.2, 31.5, 14.5)
      ..lineTo(35, 22)
      ..close();
    _drawSplitVertical(
      canvas,
      cabin,
      splitX: 24,
      leftColor: _mintLit,
      rightColor: _mintShade,
    );

    // Car lower body
    final body = Path()
      ..addRRect(
        RRect.fromLTRBR(6.5, 21, 41.5, 34.5, const Radius.circular(7)),
      );
    _drawSplitVertical(
      canvas,
      body,
      splitX: 24,
      leftColor: _greenLit,
      rightColor: _greenShade,
    );

    // Warm amber headlights
    canvas.drawCircle(const Offset(12, 27.5), 2.4, _fill(_amberLit));
    canvas.drawCircle(const Offset(36, 27.5), 2.4, _fill(_amberShade));

    // License / grille bar
    canvas.drawRRect(
      RRect.fromLTRBR(19, 26.2, 29, 29.2, const Radius.circular(1.5)),
      _fill(_mintSoft),
    );

    // Wheels
    canvas.drawRRect(
      RRect.fromLTRBR(10, 33, 17, 39.5, const Radius.circular(3)),
      _fill(_greenDeep),
    );
    canvas.drawRRect(
      RRect.fromLTRBR(31, 33, 38, 39.5, const Radius.circular(3)),
      _fill(_inkDot),
    );
  }

  @override
  bool shouldRepaint(covariant _HomeeyMenuIconPainter oldDelegate) =>
      oldDelegate.type != type;
}
