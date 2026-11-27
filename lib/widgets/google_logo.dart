import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class GoogleLogo extends StatelessWidget {
  const GoogleLogo({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: const _GooglePainter()),
    );
  }
}

class _GooglePainter extends CustomPainter {
  const _GooglePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24);
    _draw(
      canvas,
      'M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z',
      AppColors.googleBlue,
    );
    _draw(
      canvas,
      'M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z',
      AppColors.googleGreen,
    );
    _draw(
      canvas,
      'M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.06H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.94l2.85-2.22.81-.63z',
      AppColors.googleYellow,
    );
    _draw(
      canvas,
      'M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.06l3.66 2.84c.87-2.6 3.3-4.52 6.16-4.52z',
      AppColors.googleRed,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GooglePainter oldDelegate) => false;

  void _draw(Canvas canvas, String data, Color color) {
    canvas.drawPath(_parse(data), Paint()..color = color);
  }

  Path _parse(String data) {
    final tokens = RegExp(r'[MmLlHhVvCcSsZz]|-?\d*\.?\d+')
        .allMatches(data)
        .map((match) => match.group(0)!)
        .toList();
    final path = Path();
    var index = 0;
    var command = '';
    var x = 0.0;
    var y = 0.0;
    var lastControlX = 0.0;
    var lastControlY = 0.0;

    double number() => double.parse(tokens[index++]);

    while (index < tokens.length) {
      final token = tokens[index];
      if (token.length == 1 && 'MmLlHhVvCcSsZz'.contains(token)) {
        command = token;
        index++;
      }
      final relative = command == command.toLowerCase();
      switch (command.toUpperCase()) {
        case 'M':
          final nx = number();
          final ny = number();
          x = relative ? x + nx : nx;
          y = relative ? y + ny : ny;
          path.moveTo(x, y);
          lastControlX = x;
          lastControlY = y;
          command = relative ? 'l' : 'L';
        case 'L':
          final nx = number();
          final ny = number();
          x = relative ? x + nx : nx;
          y = relative ? y + ny : ny;
          path.lineTo(x, y);
          lastControlX = x;
          lastControlY = y;
        case 'H':
          final nx = number();
          x = relative ? x + nx : nx;
          path.lineTo(x, y);
          lastControlX = x;
          lastControlY = y;
        case 'V':
          final ny = number();
          y = relative ? y + ny : ny;
          path.lineTo(x, y);
          lastControlX = x;
          lastControlY = y;
        case 'C':
          final x1 = number();
          final y1 = number();
          final x2 = number();
          final y2 = number();
          final dx = number();
          final dy = number();
          final c1x = relative ? x + x1 : x1;
          final c1y = relative ? y + y1 : y1;
          final c2x = relative ? x + x2 : x2;
          final c2y = relative ? y + y2 : y2;
          final ex = relative ? x + dx : dx;
          final ey = relative ? y + dy : dy;
          path.cubicTo(c1x, c1y, c2x, c2y, ex, ey);
          x = ex;
          y = ey;
          lastControlX = c2x;
          lastControlY = c2y;
        case 'S':
          final x2 = number();
          final y2 = number();
          final dx = number();
          final dy = number();
          final c1x = 2 * x - lastControlX;
          final c1y = 2 * y - lastControlY;
          final c2x = relative ? x + x2 : x2;
          final c2y = relative ? y + y2 : y2;
          final ex = relative ? x + dx : dx;
          final ey = relative ? y + dy : dy;
          path.cubicTo(c1x, c1y, c2x, c2y, ex, ey);
          x = ex;
          y = ey;
          lastControlX = c2x;
          lastControlY = c2y;
        case 'Z':
          path.close();
      }
    }
    return path;
  }
}
