import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Lightweight custom confetti animation painted on canvas (no extra package).
class ConfettiOverlay extends StatefulWidget {
  final bool play;

  const ConfettiOverlay({super.key, required this.play});

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_ConfettiPiece> _pieces;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    final rng = math.Random(42);
    const colors = [
      Color(0xFFFFD600),
      Color(0xFFFF5252),
      Color(0xFF4CAF50),
      Color(0xFF3FA9F5),
      Color(0xFFEC407A),
      Color(0xFFFF8C42),
      Color(0xFF8E54E9),
    ];
    _pieces = List.generate(55, (i) {
      return _ConfettiPiece(
        xFraction: rng.nextDouble(),
        startDelay: rng.nextDouble() * 0.25,
        speed: 0.7 + rng.nextDouble() * 0.7,
        swayAmplitude: 14 + rng.nextDouble() * 26,
        swayFreq: 2 + rng.nextDouble() * 3,
        size: 7 + rng.nextDouble() * 9,
        rotationSpeed: (rng.nextDouble() - 0.5) * 10,
        color: colors[i % colors.length],
        isCircle: i % 3 == 0,
      );
    });
    if (widget.play) {
      _controller.forward(from: 0);
    }
  }

  @override
  void didUpdateWidget(covariant ConfettiOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.play && !oldWidget.play) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.play) return const SizedBox.shrink();
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            size: Size.infinite,
            painter: _ConfettiPainter(
              pieces: _pieces,
              progress: _controller.value,
            ),
          );
        },
      ),
    );
  }
}

class _ConfettiPiece {
  final double xFraction;
  final double startDelay;
  final double speed;
  final double swayAmplitude;
  final double swayFreq;
  final double size;
  final double rotationSpeed;
  final Color color;
  final bool isCircle;

  const _ConfettiPiece({
    required this.xFraction,
    required this.startDelay,
    required this.speed,
    required this.swayAmplitude,
    required this.swayFreq,
    required this.size,
    required this.rotationSpeed,
    required this.color,
    required this.isCircle,
  });
}

class _ConfettiPainter extends CustomPainter {
  final List<_ConfettiPiece> pieces;
  final double progress;

  const _ConfettiPainter({required this.pieces, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    final paint = Paint()..style = PaintingStyle.fill;

    for (final p in pieces) {
      final t = ((progress - p.startDelay) / (1 - p.startDelay)).clamp(0.0, 1.0);
      if (t <= 0) continue;

      final x = p.xFraction * size.width +
          math.sin(t * p.swayFreq * math.pi) * p.swayAmplitude;
      final y = -20 + t * p.speed * (size.height + 60);
      final fade = (1 - t).clamp(0.0, 1.0);
      paint.color = p.color.withValues(alpha: fade);

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(t * p.rotationSpeed);
      if (p.isCircle) {
        canvas.drawCircle(Offset.zero, p.size / 2, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.55),
            const Radius.circular(2),
          ),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
