// One-off generator for the app icon source images. Not part of the
// regular test suite (lives outside test/, so `flutter test` skips it).
// Run manually with: flutter test tool/generate_icon_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

const _purpleLight = Color(0xFFA855F7);
const _purple = Color(0xFF7B2FBE);
const _purpleDark = Color(0xFF5A1E9A);

class _DumbbellPainter extends CustomPainter {
  final bool withBackground;
  const _DumbbellPainter({required this.withBackground});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w / 2, h / 2);
    final scale = w / 1024;

    if (withBackground) {
      final bgPaint = Paint()
        ..shader = ui.Gradient.linear(
          const Offset(0, 0),
          Offset(w, h),
          const [_purpleLight, _purple, _purpleDark],
          const [0.0, 0.5, 1.0],
        );
      canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

      final vignette = Paint()
        ..shader = ui.Gradient.radial(
          center,
          w * 0.75,
          [Colors.white.withValues(alpha: 0.10), Colors.transparent],
        );
      canvas.drawRect(Rect.fromLTWH(0, 0, w, h), vignette);
    }

    final barRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: 500 * scale, height: 86 * scale),
      Radius.circular(20 * scale),
    );
    final plateWidth = 130.0 * scale;
    final plateHeight = 380.0 * scale;
    final plateRadius = Radius.circular(36 * scale);
    final leftPlate = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx - 250 * scale, center.dy),
        width: plateWidth,
        height: plateHeight,
      ),
      plateRadius,
    );
    final rightPlate = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx + 250 * scale, center.dy),
        width: plateWidth,
        height: plateHeight,
      ),
      plateRadius,
    );

    final combined = Path()
      ..addRRect(barRect)
      ..addRRect(leftPlate)
      ..addRRect(rightPlate);

    canvas.save();
    canvas.translate(0, 14 * scale);
    canvas.drawPath(
      combined,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.28)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 18 * scale),
    );
    canvas.restore();

    final fillPaint = Paint()
      ..shader = ui.Gradient.linear(
        Offset(center.dx, center.dy - 220 * scale),
        Offset(center.dx, center.dy + 220 * scale),
        [Colors.white, const Color(0xFFE9E4FA)],
      );
    canvas.drawPath(combined, fillPaint);

    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6 * scale
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(center.dx - 230 * scale, center.dy - 150 * scale),
      Offset(center.dx - 230 * scale, center.dy - 60 * scale),
      highlightPaint,
    );
    canvas.drawLine(
      Offset(center.dx + 230 * scale, center.dy - 150 * scale),
      Offset(center.dx + 230 * scale, center.dy - 60 * scale),
      highlightPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

Future<void> _capture(
  WidgetTester tester, {
  required bool withBackground,
  required String outPath,
}) async {
  tester.view.physicalSize = const Size(1024, 1024);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final key = GlobalKey();
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: RepaintBoundary(
        key: key,
        child: CustomPaint(
          size: const Size(1024, 1024),
          painter: _DumbbellPainter(withBackground: withBackground),
        ),
      ),
    ),
  );
  await tester.pump();

  final boundary =
      key.currentContext!.findRenderObject() as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1.0);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File(outPath);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('generate app icon (with background)', (tester) async {
    await _capture(
      tester,
      withBackground: true,
      outPath: 'assets/icon/icon.png',
    );
  });

  testWidgets('generate app icon foreground (transparent)', (tester) async {
    await _capture(
      tester,
      withBackground: false,
      outPath: 'assets/icon/icon_foreground.png',
    );
  });
}
