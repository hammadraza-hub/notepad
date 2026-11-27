import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class OnboardingStep2Illustration extends StatelessWidget {
  const OnboardingStep2Illustration({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 340),
      child: AspectRatio(
        aspectRatio: 340 / 260,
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
    canvas.scale(size.width / 340);

    canvas.drawCircle(
      const Offset(170, 130),
      130,
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                AppColors.primaryFixed.withValues(alpha: 0.4),
                AppColors.primaryFixed.withValues(alpha: 0),
              ],
            ).createShader(
              Rect.fromCircle(center: const Offset(170, 130), radius: 130),
            ),
    );

    _circle(canvas, 56, 48, 28, AppColors.surfaceVariant, 0.6);
    _circle(canvas, 294, 180, 22, AppColors.secondaryFixed, 0.5);
    _strokePath(
      canvas,
      'M42 200 C50 190 70 190 78 200 C86 210 106 210 114 200',
      AppColors.primaryContainer,
      2.5,
      0.25,
    );

    _at(canvas, 140, 24, 4, () {
      _shadow(canvas, 0, 0, 144, 152, 16, blur: 10, dy: 6, alpha: 0.08);
      _rrect(canvas, 0, 0, 144, 152, 16, AppColors.surfaceContainerLowest);
      _fillPath(
        canvas,
        'M0 16 C0 7.16 7.16 0 16 0 H128 C136.84 0 144 7.16 144 16 V38 H0 Z',
        AppColors.primaryContainer,
      );
      for (final x in [28, 68, 108]) {
        _rrect(canvas, x.toDouble(), -6, 6, 14, 3, AppColors.tertiary);
      }
      _svgText(canvas, 'OCTOBER', 72, 24, 11, AppColors.onPrimary, w600, 0.55);

      for (final x in [14, 44, 106]) {
        _rrect(canvas, x.toDouble(), 52, 22, 20, 6, AppColors.surface);
      }
      for (final date in [('12', 25.0), ('13', 55.0), ('15', 117.0)]) {
        _svgText(canvas, date.$1, date.$2, 66, 10, AppColors.primary, w600);
      }
      _rrect(canvas, 74, 52, 24, 20, 6, AppColors.secondaryContainer);
      _svgText(canvas, '14', 86, 66, 10, AppColors.onSecondaryContainer, w700);

      for (final x in [14, 44, 106]) {
        _rrect(canvas, x.toDouble(), 80, 22, 20, 6, AppColors.surface);
      }
      _rrect(canvas, 74, 80, 22, 20, 6, AppColors.primaryFixed);
      _svgText(canvas, '21', 85, 94, 10, AppColors.onPrimaryFixedVariant, w600);
      _rrect(canvas, 16, 118, 70, 6, 3, AppColors.surfaceVariant);
      _rrect(canvas, 16, 130, 44, 6, 3, AppColors.surfaceContainerLow);
    });

    _at(canvas, 230, 110, 12, () {
      _shadow(canvas, 0, 0, 78, 74, 10, blur: 6, dy: 4, alpha: 0.08);
      _rrect(canvas, 0, 0, 78, 74, 10, AppColors.noteRoseLight);
      _fillPath(canvas, 'M60 0 H78 V18 L60 0 Z', AppColors.noteRoseFold, 0.6);
      _rrect(canvas, 10, 18, 50, 5, 2.5, AppColors.noteRoseInk, 0.6);
      _rrect(canvas, 10, 29, 38, 5, 2.5, AppColors.noteRoseInk, 0.4);
      _rrect(canvas, 10, 40, 44, 5, 2.5, AppColors.noteRoseInk, 0.4);
      _circle(canvas, 56, 54, 7, AppColors.secondaryContainer);
    });

    _at(canvas, 32, 42, -3, () {
      _shadow(canvas, 0, 0, 168, 198, 20, blur: 14, dy: 10, alpha: 0.12);
      _rrect(canvas, 0, 0, 168, 198, 20, AppColors.surfaceContainerLowest);
      _rrect(canvas, 52, -10, 64, 20, 6, AppColors.primaryFixedDim);
      _rrect(canvas, 68, -6, 32, 6, 3, AppColors.onPrimaryFixedVariant);
      _circle(canvas, 84, 3, 3, AppColors.surfaceContainerLowest);
      _rrect(canvas, 18, 24, 72, 8, 4, AppColors.primary);
      _rrect(canvas, 96, 24, 28, 8, 4, AppColors.surfaceContainerLow);

      _at(canvas, 18, 46, 0, () {
        _checkItem(canvas, true, 84, 46, null);
      });
      _at(canvas, 18, 80, 0, () {
        _checkItem(canvas, true, 94, 56, null);
      });
      _at(canvas, 18, 114, 0, () {
        _checkItem(canvas, false, 102, 38, AppColors.secondaryContainer);
      });
      _at(canvas, 18, 148, 0, () {
        _checkItem(canvas, false, 76, 48, null);
      });

      _rrect(canvas, 18, 178, 48, 12, 6, AppColors.secondaryFixed);
      _svgText(
        canvas,
        'PERSONAL',
        42,
        187,
        7,
        AppColors.onSecondaryFixedVariant,
        w700,
      );
    });

    _at(canvas, 20, 184, -8, () {
      _shadow(canvas, 0, 0, 84, 64, 10, blur: 8, dy: 5, alpha: 0.12);
      _rrect(canvas, 0, 0, 84, 64, 10, AppColors.notePeachLight);
      canvas.drawCircle(
        const Offset(42, 7),
        5,
        Paint()..color = AppColors.secondaryContainer,
      );
      canvas.drawCircle(
        const Offset(42, 7),
        5,
        Paint()
          ..color = AppColors.surfaceContainerLowest
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      _rrect(canvas, 12, 20, 58, 5, 2.5, AppColors.secondary, 0.7);
      _rrect(canvas, 12, 30, 42, 5, 2.5, AppColors.secondary, 0.45);
      _rrect(canvas, 12, 40, 48, 5, 2.5, AppColors.secondary, 0.45);
    });

    _at(canvas, 290, 72, 0, () {
      _circle(canvas, 10, 10, 10, AppColors.secondaryContainer);
      _fillPath(
        canvas,
        'M10 5 L11.5 8.5 L15 10 L11.5 11.5 L10 15 L8.5 11.5 L5 10 L8.5 8.5 Z',
        AppColors.onSecondaryFixed,
      );
    });
    _at(canvas, 118, 12, 0, () {
      _fillPath(
        canvas,
        'M8 0 L10 5 L16 8 L10 11 L8 16 L6 11 L0 8 L6 5 Z',
        AppColors.primaryFixedDim,
      );
    });
    _circle(canvas, 22, 154, 3, AppColors.secondaryFixedDim);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _IllustrationPainter oldDelegate) => false;

  static const FontWeight w600 = FontWeight.w600;
  static const FontWeight w700 = FontWeight.w700;

  void _checkItem(
    Canvas canvas,
    bool completed,
    double lineWidth,
    double lineWidth2,
    Color? dotColor,
  ) {
    if (completed) {
      _rrect(canvas, 0, 0, 22, 22, 7, AppColors.primaryFixedDim);
      _strokePath(
        canvas,
        'M6 11 L9.5 14.5 L16 7.5',
        AppColors.onPrimaryFixed,
        2.5,
      );
    } else {
      _rrect(canvas, 0, 0, 22, 22, 7, AppColors.surfaceContainerLow);
      if (dotColor != null) {
        _circle(canvas, 11, 11, 4.5, dotColor);
      }
    }
    _rrect(
      canvas,
      30,
      5,
      lineWidth,
      6,
      3,
      dotColor != null ? AppColors.onSurface : AppColors.outline,
      dotColor != null ? 1 : 0.6,
    );
    _rrect(
      canvas,
      30,
      14,
      lineWidth2,
      4,
      2,
      dotColor ?? AppColors.outlineVariant,
      dotColor != null ? 0.9 : 1,
    );
  }

  void _circle(
    Canvas canvas,
    double x,
    double y,
    double radius,
    Color color, [
    double alpha = 1,
  ]) {
    canvas.drawCircle(
      Offset(x, y),
      radius,
      Paint()..color = color.withValues(alpha: alpha),
    );
  }

  void _rrect(
    Canvas canvas,
    double x,
    double y,
    double width,
    double height,
    double radius,
    Color color, [
    double alpha = 1,
  ]) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, width, height),
        Radius.circular(radius),
      ),
      Paint()..color = color.withValues(alpha: alpha),
    );
  }

  void _shadow(
    Canvas canvas,
    double x,
    double y,
    double width,
    double height,
    double radius, {
    double blur = 8,
    double dy = 4,
    double alpha = 0.1,
  }) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y + dy, width, height),
        Radius.circular(radius),
      ),
      Paint()
        ..color = AppColors.primary.withValues(alpha: alpha)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur),
    );
  }

  void _fillPath(Canvas canvas, String data, Color color, [double alpha = 1]) {
    canvas.drawPath(
      _svgPath(data),
      Paint()..color = color.withValues(alpha: alpha),
    );
  }

  void _strokePath(
    Canvas canvas,
    String data,
    Color color,
    double width, [
    double alpha = 1,
  ]) {
    canvas.drawPath(
      _svgPath(data),
      Paint()
        ..color = color.withValues(alpha: alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _svgText(
    Canvas canvas,
    String text,
    double centerX,
    double baselineY,
    double fontSize,
    Color color,
    FontWeight weight, [
    double letterSpacing = 0,
  ]) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: weight,
          letterSpacing: letterSpacing,
          color: color,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      Offset(centerX - painter.width / 2, baselineY - fontSize),
    );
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
