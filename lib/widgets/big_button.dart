import 'package:material_ui/material_ui.dart';

import '../services/sound_service.dart';

/// Very big, chunky, rounded tactile button designed for small fingers.
class BigButton extends StatefulWidget {
  final String label;
  final String? subLabel;
  final String? emoji;
  final IconData? icon;
  final Color color;
  final Color textColor;
  final VoidCallback? onPressed;
  final double minHeight;
  final double fontSize;
  final bool expandWidth;

  const BigButton({
    super.key,
    required this.label,
    this.subLabel,
    this.emoji,
    this.icon,
    required this.color,
    this.textColor = Colors.white,
    this.onPressed,
    this.minHeight = 64,
    this.fontSize = 20,
    this.expandWidth = true,
  });

  @override
  State<BigButton> createState() => _BigButtonState();
}

class _BigButtonState extends State<BigButton> {
  bool _pressed = false;

  Color _darken(Color c, [double amount = 0.16]) {
    final hsl = HSLColor.fromColor(c);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = widget.onPressed == null;
    final bgColor = disabled ? Colors.grey.shade400 : widget.color;
    final shadowColor = _darken(bgColor);

    final content = Row(
      mainAxisSize: widget.expandWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.emoji != null) ...[
          Text(
            widget.emoji!,
            style: TextStyle(fontSize: widget.fontSize + 8),
          ),
          const SizedBox(width: 10),
        ] else if (widget.icon != null) ...[
          Icon(
            widget.icon,
            color: widget.textColor,
            size: widget.fontSize + 8,
          ),
          const SizedBox(width: 10),
        ],
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                widget.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.textColor,
                  fontSize: widget.fontSize,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                ),
              ),
              if (widget.subLabel != null && widget.subLabel!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  widget.subLabel!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: widget.textColor.withValues(alpha: 0.9),
                    fontSize: (widget.fontSize - 5).clamp(13, 18).toDouble(),
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );

    return GestureDetector(
      onTapDown: disabled ? null : (_) => setState(() => _pressed = true),
      onTapUp: disabled
          ? null
          : (_) {
              setState(() => _pressed = false);
              SoundService.instance.playTap();
              widget.onPressed?.call();
            },
      onTapCancel: disabled ? null : () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 90),
        width: widget.expandWidth ? double.infinity : null,
        constraints: BoxConstraints(minHeight: widget.minHeight),
        margin: EdgeInsets.only(top: _pressed ? 4 : 0, bottom: _pressed ? 0 : 4),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              offset: Offset(0, _pressed ? 2 : 5),
              blurRadius: 0,
            ),
          ],
        ),
        child: content,
      ),
    );
  }
}
