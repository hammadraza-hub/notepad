import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class OnboardingStep3Illustration extends StatelessWidget {
  const OnboardingStep3Illustration({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 340),
      child: AspectRatio(
        aspectRatio: 1,
        child: CustomPaint(painter: const _IllustrationPainter()),
      ),
    );
  }
}

class _IllustrationPainter extends CustomPainter {
  const _IllustrationPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 320);

    _glow(
      canvas,
      const Offset(160, 160),
      144,
      AppColors.surfaceContainerHigh,
      0.4,
    );
    _glow(canvas, const Offset(160, 160), 128, AppColors.primaryFixed, 0.35);
    _glow(canvas, const Offset(160, 160), 104, AppColors.secondaryFixed, 0.3);

    _dashedCircle(
      canvas,
      160,
      160,
      118,
      AppColors.primaryFixedDim,
      0.4,
      1.5,
      4,
      6,
    );
    _dashedCircle(
      canvas,
      160,
      160,
      92,
      AppColors.primaryContainer,
      0.25,
      1.5,
      6,
      8,
    );

    _at(canvas, 38, 90, -10, () {
      _rrect(canvas, 0, 0, 64, 64, 14, _fill(AppColors.notePurpleTint));
      _rrect(canvas, 10, 14, 34, 6, 3, _fill(AppColors.notePurpleLine, 0.8));
      _rrect(
        canvas,
        10,
        26,
        44,
        4,
        2,
        _fill(AppColors.notePurpleLineLight, 0.6),
      );
      _rrect(
        canvas,
        10,
        36,
        28,
        4,
        2,
        _fill(AppColors.notePurpleLineLight, 0.6),
      );
      _circle(canvas, 48, 48, 6, AppColors.notePurpleDot, 0.2);
    });

    _at(canvas, 222, 70, 12, () {
      _rrect(canvas, 0, 0, 62, 62, 14, _fill(AppColors.noteBlueTint));
      _rrect(canvas, 10, 14, 30, 6, 3, _fill(AppColors.noteBlueLine, 0.8));
      _rrect(canvas, 10, 26, 42, 4, 2, _fill(AppColors.noteBlueLineLight, 0.6));
      _rrect(canvas, 10, 36, 24, 4, 2, _fill(AppColors.noteBlueLineLight, 0.6));
      _strokePath(
        canvas,
        'M44 42L47 45L53 39',
        _stroke(AppColors.noteBlueCheck, 2),
      );
    });

    _at(canvas, 48, 195, 8, () {
      _rrect(canvas, 0, 0, 58, 58, 14, _fill(AppColors.noteGreenTint));
      _rrect(canvas, 10, 14, 26, 5, 2.5, _fill(AppColors.noteGreenLine, 0.8));
      _rrect(
        canvas,
        10,
        25,
        38,
        4,
        2,
        _fill(AppColors.noteGreenLineLight, 0.6),
      );
      _rrect(
        canvas,
        10,
        34,
        32,
        4,
        2,
        _fill(AppColors.noteGreenLineLight, 0.6),
      );
      _circle(canvas, 42, 44, 4, AppColors.noteGreenDot, 0.4);
    });

    _circle(canvas, 160, 52, 3.5, AppColors.secondaryContainer);
    _circle(canvas, 260, 190, 4, AppColors.primaryContainer, 0.7);
    _circle(canvas, 210, 245, 3, AppColors.secondaryContainer, 0.8);
    _circle(canvas, 105, 85, 2.5, AppColors.primary, 0.5);

    final cloudShader = const LinearGradient(
      colors: [AppColors.surfaceContainerLowest, AppColors.surfaceContainerLow],
    ).createShader(const Rect.fromLTWH(60, 90, 190, 140));
    _fillPath(
      canvas,
      'M225 185C241.569 185 255 171.569 255 155C255 139.736 243.606 127.135 228.895 125.275C226.792 105.512 210.149 90 190 90C181.701 90 174.004 92.6288 167.72 97.1082C161.42 90.3541 152.428 86 142.5 86C123.998 86 109 101 109 119.5C109 121.229 109.13 122.929 109.382 124.588C95.545 126.974 85 139.011 85 153.5C85 170.9 99.1 185 116.5 185H225Z',
      Paint()..shader = cloudShader,
      shadow: true,
    );

    final syncPaint = _stroke(AppColors.primaryFixedDim, 2.5);
    _strokePath(
      canvas,
      'M125 142C128.5 131 139 123 151.5 123C158 123 163.5 125.5 168 129.5',
      syncPaint,
    );
    _strokePath(canvas, 'M168 123.5V130H161.5', syncPaint);
    _strokePath(
      canvas,
      'M195 168C191.5 179 181 187 168.5 187C162 187 156.5 184.5 152 180.5',
      syncPaint,
    );
    _strokePath(canvas, 'M152 186.5V180H158.5', syncPaint);

    final shackleShader = const LinearGradient(
      colors: [AppColors.secondaryContainer, AppColors.secondaryFixedDim],
    ).createShader(const Rect.fromLTWH(140, 145, 40, 40));
    final shacklePaint = Paint()
      ..shader = shackleShader
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    _strokePath(
      canvas,
      'M147 142V128C147 120.82 152.82 115 160 115C167.18 115 173 120.82 173 128V142',
      shacklePaint,
    );

    final bodyShader = const LinearGradient(
      colors: [AppColors.primaryContainer, AppColors.primary],
    ).createShader(const Rect.fromLTWH(130, 130, 60, 80));
    _rrect(
      canvas,
      135,
      138,
      50,
      42,
      12,
      Paint()..shader = bodyShader,
      shadow: true,
    );

    _circle(canvas, 160, 155, 4.5, AppColors.secondaryContainer);
    _fillPath(
      canvas,
      'M158.5 157.5L157 167H163L161.5 157.5',
      _fill(AppColors.secondaryContainer),
    );
    _circle(canvas, 143, 146, 2, AppColors.primaryFixedDim, 0.8);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _IllustrationPainter oldDelegate) => false;

  Paint _fill(Color color, [double alpha = 1]) {
    return Paint()..color = color.withValues(alpha: alpha);
  }

  Paint _stroke(Color color, [double width = 2]) {
    return Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
  }

  void _glow(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    double alpha,
  ) {
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: alpha),
            color.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );
  }

  void _dashedCircle(
    Canvas canvas,
    double centerX,
    double centerY,
    double radius,
    Color color,
    double alpha,
    double width,
    double dash,
    double gap,
  ) {
    final paint = Paint()
      ..color = color.withValues(alpha: alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    final rect = Rect.fromCircle(
      center: Offset(centerX, centerY),
      radius: radius,
    );
    final step = (dash + gap) / radius;
    for (var angle = 0.0; angle < math.pi * 2; angle += step) {
      canvas.drawArc(rect, angle, dash / radius, false, paint);
    }
  }

  void _circle(
    Canvas canvas,
    double x,
    double y,
    double radius,
    Color color, [
    double alpha = 1,
  ]) {
    canvas.drawCircle(Offset(x, y), radius, _fill(color, alpha));
  }

  void _rrect(
    Canvas canvas,
    double x,
    double y,
    double width,
    double height,
    double radius,
    Paint paint, {
    bool shadow = false,
  }) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(x, y, width, height),
      Radius.circular(radius),
    );
    if (shadow) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y + 6, width, height),
          Radius.circular(radius),
        ),
        Paint()
          ..color = AppColors.primary.withValues(alpha: 0.08)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }
    canvas.drawRRect(rect, paint);
  }

  void _fillPath(
    Canvas canvas,
    String data,
    Paint paint, {
    bool shadow = false,
  }) {
    final path = _svgPath(data);
    if (shadow) {
      canvas.save();
      canvas.translate(0, 6);
      canvas.drawPath(
        path,
        Paint()
          ..color = AppColors.primary.withValues(alpha: 0.08)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
      canvas.restore();
    }
    canvas.drawPath(path, paint);
  }

  void _strokePath(Canvas canvas, String data, Paint paint) {
    canvas.drawPath(_svgPath(data), paint);
  }

  void _at(
    Canvas canvas,
    double x,
    double y,
    double degrees,
    VoidCallback draw,
  ) {
    canvas.save();
    canvas.translate(x, y);
    if (degrees != 0) {
      canvas.rotate(degrees * math.pi / 180);
    }
    draw();
    canvas.restore();
  }

  Path _svgPath(String data) {
    final tokens = RegExp(r'[MLHVCZ]|-?\d+(?:\.\d+)?|-?\.\d+')
        .allMatches(data)
        .map((match) => match.group(0)!)
        .toList();
    final path = Path();
    var index = 0;
    var command = '';
    var x = 0.0;
    var y = 0.0;

    double number() => double.parse(tokens[index++]);

    while (index < tokens.length) {
      if (tokens[index].length == 1 && 'MLHVCZ'.contains(tokens[index])) {
        command = tokens[index++];
      }
      switch (command) {
        case 'M':
          x = number();
          y = number();
          path.moveTo(x, y);
          command = 'L';
        case 'L':
          x = number();
          y = number();
          path.lineTo(x, y);
        case 'H':
          x = number();
          path.lineTo(x, y);
        case 'V':
          y = number();
          path.lineTo(x, y);
        case 'C':
          final x1 = number();
          final y1 = number();
          final x2 = number();
          final y2 = number();
          final endX = number();
          final endY = number();
          path.cubicTo(x1, y1, x2, y2, endX, endY);
          x = endX;
          y = endY;
        case 'Z':
          path.close();
          command = '';
      }
    }
    return path;
  }
}
