import 'package:flutter/material.dart';
import 'dart:math' as math;

class FlowerIconPainter extends CustomPainter {
  final String flowerId;
  FlowerIconPainter(this.flowerId);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stemPaint = Paint()
      ..color = const Color(0xFF6B8E78)
      ..strokeWidth = w * 0.05
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(w * 0.5, h * 0.55), Offset(w * 0.5, h * 0.9), stemPaint);

    if (flowerId == 'rose') {
      canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.24, Paint()..color = const Color(0xFFE8A5B2));
      canvas.drawCircle(Offset(w * 0.5, h * 0.36), w * 0.18, Paint()..color = const Color(0xFFD88C9A));
      canvas.drawCircle(Offset(w * 0.5, h * 0.34), w * 0.11, Paint()..color = const Color(0xFFB96B7A));
    } else if (flowerId == 'tulip') {
      final path = Path()
        ..moveTo(w * 0.33, h * 0.25)
        ..lineTo(w * 0.43, h * 0.20)
        ..lineTo(w * 0.5, h * 0.26)
        ..lineTo(w * 0.57, h * 0.20)
        ..lineTo(w * 0.67, h * 0.25)
        ..lineTo(w * 0.67, h * 0.42)
        ..quadraticBezierTo(w * 0.67, h * 0.56, w * 0.5, h * 0.56)
        ..quadraticBezierTo(w * 0.33, h * 0.56, w * 0.33, h * 0.42)
        ..close();
      canvas.drawPath(path, Paint()..color = const Color(0xFFF5EFE6));
      canvas.drawPath(
        path,
        Paint()
          ..color = const Color(0xFFDFD5C7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    } else if (flowerId == 'carnation') {
      canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.23, Paint()..color = const Color(0xFFF2B8C2));
      canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.16, Paint()..color = const Color(0xFFE094A2));
      canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.09, Paint()..color = const Color(0xFFC77484));
    } else if (flowerId == 'babysbreath') {
      final dotPaint = Paint()..color = Colors.white;
      final borderPaint = Paint()
        ..color = const Color(0xFFD8D2C9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2;
      final points = [
        Offset(w * 0.35, h * 0.36),
        Offset(w * 0.5, h * 0.28),
        Offset(w * 0.65, h * 0.35),
        Offset(w * 0.42, h * 0.45),
        Offset(w * 0.58, h * 0.45),
      ];
      for (final p in points) {
        canvas.drawCircle(p, w * 0.06, dotPaint);
        canvas.drawCircle(p, w * 0.06, borderPaint);
      }
    } else if (flowerId == 'sunflower') {
      canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.24, Paint()..color = const Color(0xFFF2B84B));
      canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.19, Paint()..color = const Color(0xFFF7CE68));
      canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.11, Paint()..color = const Color(0xFF5C3D2E));
    } else {
      // Eucalyptus
      final leafPaint = Paint()..color = const Color(0xFF7FA38C);
      canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.38, h * 0.55), width: w * 0.18, height: h * 0.12), leafPaint);
      canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.62, h * 0.45), width: w * 0.18, height: h * 0.12), leafPaint);
      canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.38, h * 0.35), width: w * 0.16, height: h * 0.11), leafPaint);
      canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.5, h * 0.22), width: w * 0.12, height: h * 0.15), leafPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class BouquetPainter extends CustomPainter {
  final Map<String, int> quantities;
  final Color wrapColor;
  final Color ribbonColor;

  BouquetPainter({
    required this.quantities,
    required this.wrapColor,
    required this.ribbonColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 220;
    final sy = size.height / 220;
    canvas.scale(sx, sy);

    // 1. Back Wrapping Paper
    final backWrap = Path()
      ..moveTo(45, 78)
      ..lineTo(110, 22)
      ..lineTo(175, 78)
      ..lineTo(142, 155)
      ..lineTo(78, 155)
      ..close();
    canvas.drawPath(backWrap, Paint()..color = wrapColor.withOpacity(0.88));

    // 2. Greenery Base
    final greenPaint = Paint()..color = const Color(0xFF6B8E78);
    canvas.save();
    canvas.translate(62, 96);
    canvas.rotate(-35 * math.pi / 180);
    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: 44, height: 24), greenPaint);
    canvas.restore();

    canvas.save();
    canvas.translate(158, 96);
    canvas.rotate(35 * math.pi / 180);
    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: 44, height: 24), greenPaint);
    canvas.restore();

    // 3. Flower Dome
    final activeIds = quantities.entries.where((e) => e.value > 0).map((e) => e.key).toList();
    final colors = <String, List<Color>>{
      'rose': [const Color(0xFFD88C9A), const Color(0xFFE8A5B2), const Color(0xFFB96B7A)],
      'tulip': [const Color(0xFFF7F2EA), const Color(0xFFEFE7DA), const Color(0xFFFAF7F2)],
      'carnation': [const Color(0xFFF2B8C2), const Color(0xFFE094A2), const Color(0xFFF7CDD4)],
      'babysbreath': [Colors.white, const Color(0xFFF5F3EF)],
      'sunflower': [const Color(0xFFF2B84B), const Color(0xFFF7CE68)],
      'eucalyptus': [const Color(0xFF6B8E78), const Color(0xFF8FB29B)],
    };

    final positions = [
      const Offset(110, 65),
      const Offset(82, 76),
      const Offset(138, 76),
      const Offset(64, 96),
      const Offset(96, 94),
      const Offset(126, 94),
      const Offset(156, 96),
      const Offset(80, 114),
      const Offset(110, 112),
      const Offset(140, 114),
    ];

    if (activeIds.isEmpty) {
      canvas.drawCircle(const Offset(110, 95), 24, Paint()..color = const Color(0xFFECE6E2));
    } else {
      for (int i = 0; i < positions.length; i++) {
        final type = activeIds[i % activeIds.length];
        final palette = colors[type] ?? [const Color(0xFFD88C9A)];
        final fill = palette[i % palette.length];
        final pos = positions[i];

        if (type == 'sunflower') {
          canvas.drawCircle(pos, 20, Paint()..color = fill);
          canvas.drawCircle(pos, 9, Paint()..color = const Color(0xFF5C3D2E));
        } else if (type == 'babysbreath') {
          final whiteP = Paint()..color = Colors.white;
          final strokeP = Paint()
            ..color = const Color(0xFFE2DDD5)
            ..style = PaintingStyle.stroke;
          for (final off in [const Offset(-5, -3), const Offset(5, 3), const Offset(2, -6)]) {
            canvas.drawCircle(pos + off, 5, whiteP);
            canvas.drawCircle(pos + off, 5, strokeP);
          }
        } else {
          canvas.drawCircle(pos, 20, Paint()..color = fill);
          canvas.drawCircle(pos, 11, Paint()..color = Colors.white.withOpacity(0.22));
        }
      }
    }

    // 4. Front Folded Wrapping Cone
    final leftCone = Path()
      ..moveTo(52, 104)
      ..lineTo(110, 132)
      ..lineTo(134, 198)
      ..lineTo(86, 198)
      ..close();
    canvas.drawPath(leftCone, Paint()..color = wrapColor);

    final rightCone = Path()
      ..moveTo(168, 104)
      ..lineTo(110, 132)
      ..lineTo(86, 198)
      ..lineTo(134, 198)
      ..close();
    canvas.drawPath(rightCone, Paint()..color = wrapColor.withOpacity(0.95));

    // 5. Ribbon Band & Bow
    final ribbonPaint = Paint()..color = ribbonColor;
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(88, 144, 44, 9), const Radius.circular(4.5)),
      ribbonPaint,
    );
    canvas.drawCircle(const Offset(110, 148), 5.5, ribbonPaint);

    final tailPaint = Paint()
      ..color = ribbonColor
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(107, 151), const Offset(97, 174), tailPaint);
    canvas.drawLine(const Offset(113, 151), const Offset(123, 174), tailPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
