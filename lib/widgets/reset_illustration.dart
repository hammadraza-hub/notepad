import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class ResetIllustration extends StatelessWidget {
  const ResetIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 96,
      height: 96,
      child: CustomPaint(painter: _ResetPainter()),
    );
  }
}

class _ResetPainter extends CustomPainter {
  const _ResetPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 96);

    _circle(canvas, 20, 22, 3.5, AppColors.amberKey, 0.85);
    _fillPath(
      canvas,
      'M80 20L81.5 24.5L86 26L81.5 27.5L80 32L78.5 27.5L74 26L78.5 24.5L80 20Z',
      AppColors.primaryContainer,
    );
    _circle(canvas, 16, 74, 2.5, AppColors.primaryFixedDim);

    _rrect(canvas, 14, 30, 68, 48, 10, AppColors.surfaceContainerLowest);
    _fillPath(
      canvas,
      'M14 36C14 32.6863 16.6863 30 20 30H76C79.3137 30 82 32.6863 82 36L48 56L14 36Z',
      AppColors.surfaceVariant,
    );
    _strokePath(canvas, 'M14 70L38 50', AppColors.outlineVariant, 2);
    _strokePath(canvas, 'M82 70L58 50', AppColors.outlineVariant, 2);

    canvas.save();
    canvas.translate(30, 20);
    canvas.rotate(-4 * 3.141592653589793 / 180);
    canvas.translate(-30, -20);
    _rrect(canvas, 30, 20, 36, 26, 4, AppColors.noteYellow);
    _strokePath(canvas, 'M36 28H56', AppColors.secondary, 2, 0.4);
    _strokePath(canvas, 'M36 34H52', AppColors.secondary, 2, 0.4);
    canvas.restore();

    canvas.save();
    canvas.translate(0, 4);
    canvas.drawCircle(
      const Offset(50, 54),
      10,
      Paint()
        ..color = AppColors.secondary.withValues(alpha: 0.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    _fillPath(
      canvas,
      'M57 54H74V61H69V57H65V61H61V54',
      AppColors.secondary.withValues(alpha: 0.25),
    );
    canvas.restore();

    _circle(canvas, 50, 54, 10, AppColors.secondaryContainer);
    _circle(canvas, 50, 54, 5, AppColors.surfaceContainerLowest);
    _fillPath(
      canvas,
      'M57 54H74V61H69V57H65V61H61V54',
      AppColors.secondaryContainer,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ResetPainter oldDelegate) => false;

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
    Color color,
  ) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, width, height),
        Radius.circular(radius),
      ),
      Paint()..color = color,
    );
  }

  void _fillPath(Canvas canvas, String data, Color color) {
    canvas.drawPath(_svgPath(data), Paint()..color = color);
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
