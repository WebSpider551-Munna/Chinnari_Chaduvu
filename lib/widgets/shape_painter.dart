import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Crisp vector geometric shapes drawn with CustomPaint (zero external images).
class ShapeIcon extends StatelessWidget {
  final String shapeKey;
  final Color color;
  final double size;

  const ShapeIcon({
    super.key,
    required this.shapeKey,
    required this.color,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ShapePainter(shapeKey: shapeKey, color: color),
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  final String shapeKey;
  final Color color;

  const _ShapePainter({
    required this.shapeKey,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = Colors.white.withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;
    final r = math.min(w, h) * 0.44;

    switch (shapeKey) {
      case 'circle':
        canvas.drawCircle(Offset(cx, cy), r, fill);
        canvas.drawCircle(Offset(cx, cy), r * 0.85, stroke);
      case 'square':
        final rect = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx, cy), width: r * 1.85, height: r * 1.85),
          const Radius.circular(8),
        );
        canvas.drawRRect(rect, fill);
        canvas.drawRRect(rect.deflate(4), stroke);
      case 'rectangle':
        final rect = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx, cy), width: w * 0.9, height: h * 0.56),
          const Radius.circular(8),
        );
        canvas.drawRRect(rect, fill);
        canvas.drawRRect(rect.deflate(4), stroke);
      case 'triangle':
        final path = Path()
          ..moveTo(cx, cy - r)
          ..lineTo(cx + r, cy + r * 0.88)
          ..lineTo(cx - r, cy + r * 0.88)
          ..close();
        canvas.drawPath(path, fill);
        canvas.drawPath(path, stroke);
      case 'diamond':
        final path = Path()
          ..moveTo(cx, cy - r)
          ..lineTo(cx + r * 0.82, cy)
          ..lineTo(cx, cy + r)
          ..lineTo(cx - r * 0.82, cy)
          ..close();
        canvas.drawPath(path, fill);
        canvas.drawPath(path, stroke);
      case 'star':
        final path = Path();
        const points = 5;
        for (int i = 0; i < points * 2; i++) {
          final radius = i.isEven ? r : r * 0.46;
          final angle = -math.pi / 2 + i * math.pi / points;
          final x = cx + math.cos(angle) * radius;
          final y = cy + math.sin(angle) * radius;
          if (i == 0) {
            path.moveTo(x, y);
          } else {
            path.lineTo(x, y);
          }
        }
        path.close();
        canvas.drawPath(path, fill);
        canvas.drawPath(path, stroke);
      default:
        canvas.drawCircle(Offset(cx, cy), r, fill);
    }
  }

  @override
  bool shouldRepaint(covariant _ShapePainter oldDelegate) {
    return oldDelegate.shapeKey != shapeKey || oldDelegate.color != color;
  }
}
