import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: AspectRatio(
        aspectRatio: 320 / 280,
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

    _glow(canvas, const Offset(160, 132), 140, AppColors.primaryFixed, 0.5);
    _glow(canvas, const Offset(210, 170), 100, AppColors.secondaryFixed, 0.35);

    _fillPath(
      canvas,
      'M52 48L55.5 36L59 48L71 51.5L59 55L55.5 67L52 55L40 51.5L52 48Z',
      AppColors.secondaryContainer,
      0.9,
    );
    _fillPath(
      canvas,
      'M268 184L270.5 174L273 184L283 186.5L273 189L270.5 199L268 189L258 186.5L268 184Z',
      AppColors.secondaryContainer,
      0.8,
    );
    _circle(canvas, 282, 74, 4.5, AppColors.primaryFixedDim, 0.85);
    _circle(canvas, 38, 180, 3.5, AppColors.secondaryFixedDim, 0.75);
    _circle(canvas, 86, 24, 3, AppColors.primaryContainer, 0.6);

    _rotated(canvas, 70, 85, -12, () {
      _shadow(canvas, 24, 66, 80, 92, 14, blur: 10, dy: 6);
      _rrect(canvas, 24, 60, 80, 92, 14, AppColors.noteBluePastel, 0.92);
      _rrect(canvas, 36, 76, 38, 6, 3, AppColors.noteBlueInk, 0.35);
      _rrect(canvas, 36, 90, 56, 4, 2, AppColors.noteBlueInk, 0.2);
      _rrect(canvas, 36, 100, 48, 4, 2, AppColors.noteBlueInk, 0.2);
      _circle(canvas, 88, 128, 6, AppColors.noteBlueInk, 0.25);
    });

    _rotated(canvas, 246, 100, 14, () {
      _shadow(canvas, 206, 78, 76, 88, 14, blur: 10, dy: 6);
      _rrect(canvas, 206, 72, 76, 88, 14, AppColors.notePinkPastel, 0.92);
      for (final y in [92, 106, 120]) {
        _circle(canvas, 222, y.toDouble(), 4, AppColors.notePinkInk, 0.4);
      }
      _rrect(canvas, 232, 90, 36, 4, 2, AppColors.notePinkInk, 0.35);
      _rrect(canvas, 232, 104, 30, 4, 2, AppColors.notePinkInk, 0.35);
      _rrect(canvas, 232, 118, 40, 4, 2, AppColors.notePinkInk, 0.35);
    });

    _rotated(canvas, 160, 148, -3, () {
      _shadow(canvas, 80, 74, 160, 170, 18, blur: 14, dy: 10, alpha: 0.12);
      _rrect(canvas, 80, 64, 160, 170, 18, AppColors.noteYellow);
      _rrect(canvas, 135, 58, 50, 12, 6, AppColors.noteYellowDeep, 0.5);
      _rrect(canvas, 102, 90, 82, 9, 4.5, AppColors.primaryContainer, 0.75);
      _rrect(canvas, 102, 112, 116, 5, 2.5, AppColors.onSurfaceVariant, 0.25);
      _rrect(canvas, 102, 125, 104, 5, 2.5, AppColors.onSurfaceVariant, 0.25);
      _rrect(canvas, 102, 138, 112, 5, 2.5, AppColors.onSurfaceVariant, 0.25);
      _fillPath(
        canvas,
        'M112 178C112 171.373 117.373 166 124 166C130.627 166 136 171.373 136 178C136 182.2 133.8 185.8 130.5 188L130.5 192L117.5 192L117.5 188C114.2 185.8 112 182.2 112 178Z',
        AppColors.secondaryContainer,
        0.9,
      );
      _rrect(canvas, 119, 194, 10, 2, 1, AppColors.onSecondaryContainer);
      _strokePath(
        canvas,
        'M148 174L152 178L162 168',
        AppColors.primaryContainer,
        3,
      );
      _rrect(canvas, 168, 172, 50, 5, 2.5, AppColors.primaryContainer, 0.6);
      _strokePath(
        canvas,
        'M148 192L152 196L162 186',
        AppColors.primaryContainer,
        3,
      );
      _rrect(canvas, 168, 190, 40, 5, 2.5, AppColors.primaryContainer, 0.6);
    });

    _fillPath(
      canvas,
      'M210 248C214 220 226 195 244 178L262 194C248 212 238 232 232 256L210 248Z',
      AppColors.primaryContainer,
    );
    canvas.save();
    canvas.translate(236, 180);
    canvas.rotate(-25 * math.pi / 180);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: 22, height: 18),
      Paint()..color = AppColors.secondaryFixed,
    );
    canvas.restore();
    _circle(canvas, 230, 184, 5, AppColors.secondaryFixedDim);

    _rotated(canvas, 220, 180, -40, () {
      _shadow(canvas, 210, 126, 16, 88, 8, blur: 6, dy: 4, alpha: 0.16);
      _rrect(canvas, 210, 120, 16, 88, 8, AppColors.secondaryContainer);
      _rrect(canvas, 210, 172, 16, 4, 0, AppColors.onSecondaryContainer, 0.25);
      _rrect(canvas, 210, 180, 16, 4, 0, AppColors.onSecondaryContainer, 0.25);
      _fillPath(
        canvas,
        'M210 208L218 226L226 208L210 208Z',
        AppColors.onSecondaryFixed,
      );
      _circle(canvas, 218, 226, 2, AppColors.primary);
      _rrect(
        canvas,
        213,
        126,
        3,
        66,
        1.5,
        AppColors.surfaceContainerLowest,
        0.45,
      );
    });

    _circle(canvas, 188, 188, 3, AppColors.primaryContainer);
    _strokePath(canvas, 'M188 183L188 180', AppColors.primaryContainer, 2);
    _strokePath(canvas, 'M188 196L188 193', AppColors.primaryContainer, 2);
    _strokePath(canvas, 'M183 188L180 188', AppColors.primaryContainer, 2);
    _strokePath(canvas, 'M196 188L193 188', AppColors.primaryContainer, 2);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _IllustrationPainter oldDelegate) => false;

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
        ..color = AppColors.onSurface.withValues(alpha: alpha)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur),
    );
  }

  void _fillPath(Canvas canvas, String data, Color color, [double alpha = 1]) {
    canvas.drawPath(
      _svgPath(data),
      Paint()..color = color.withValues(alpha: alpha),
    );
  }

  void _strokePath(Canvas canvas, String data, Color color, double width) {
    canvas.drawPath(
      _svgPath(data),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _rotated(
    Canvas canvas,
    double centerX,
    double centerY,
    double degrees,
    VoidCallback draw,
  ) {
    canvas.save();
    canvas.translate(centerX, centerY);
    canvas.rotate(degrees * math.pi / 180);
    canvas.translate(-centerX, -centerY);
    draw();
    canvas.restore();
  }

  Path _svgPath(String data) {
    final tokens = RegExp(r'[MLCZ]|-?\d+(?:\.\d+)?|-?\.\d+')
        .allMatches(data)
        .map((match) => match.group(0)!)
        .toList();
    final path = Path();
    var index = 0;
    var command = '';

    double number() => double.parse(tokens[index++]);

    while (index < tokens.length) {
      if (tokens[index].length == 1 && 'MLCZ'.contains(tokens[index])) {
        command = tokens[index++];
      }
      switch (command) {
        case 'M':
          path.moveTo(number(), number());
          command = 'L';
        case 'L':
          path.lineTo(number(), number());
        case 'C':
          path.cubicTo(
            number(),
            number(),
            number(),
            number(),
            number(),
            number(),
          );
        case 'Z':
          path.close();
          command = '';
      }
    }
    return path;
  }
}
