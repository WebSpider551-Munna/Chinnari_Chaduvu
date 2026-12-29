import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import 'shape_painter.dart';

/// Colourful tap-to-hear infographic card rendering emojis, vector shapes,
/// equations, comparisons, number sequences, and colour swatches.
class InfographicCard extends StatefulWidget {
  final TopicVisualData visualData;
  final bool compact;

  const InfographicCard({
    super.key,
    required this.visualData,
    this.compact = false,
  });

  @override
  State<InfographicCard> createState() => _InfographicCardState();
}

class _InfographicCardState extends State<InfographicCard> {
  static final RegExp _teluguRegex = RegExp(r'[\u0C00-\u0C7F]');
  int? _activeIndex;

  String _speakTextFor(VisualItem item) {
    final isTelugu = TtsService.instance.isTeluguSelected;
    if (isTelugu) {
      if (_teluguRegex.hasMatch(item.subLabel)) {
        return item.subLabel.replaceAll('↔', ' ').trim();
      }
      if (_teluguRegex.hasMatch(item.label)) {
        return item.label.replaceAll('↔', ' ').trim();
      }
      if (_teluguRegex.hasMatch(item.emoji)) {
        return '${item.emoji}, ${item.label}';
      }
      return item.subLabel.isNotEmpty ? '${item.label}, ${item.subLabel}' : item.label;
    } else {
      return item.label.isNotEmpty ? item.label : item.subLabel;
    }
  }

  Future<void> _onTapItem(int index, VisualItem item) async {
    setState(() => _activeIndex = index);
    SoundService.instance.playTap();
    await TtsService.instance.speak(_speakTextFor(item));
    if (mounted) {
      Future.delayed(const Duration(milliseconds: 900), () {
        if (mounted && _activeIndex == index) {
          setState(() => _activeIndex = null);
        }
      });
    }
  }

  Future<void> _onTapEquation() async {
    final v = widget.visualData;
    final spoken = v.footerText ??
        '${v.equationLeft ?? ''} ${v.equationOperator ?? ''} ${v.equationRight ?? ''} = ${v.equationResult ?? ''}';
    setState(() => _activeIndex = -1);
    SoundService.instance.playTap();
    await TtsService.instance.speak(spoken.replaceAll('\n', ' '));
    if (mounted) {
      Future.delayed(const Duration(milliseconds: 900), () {
        if (mounted && _activeIndex == -1) {
          setState(() => _activeIndex = null);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final visualData = widget.visualData;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(widget.compact ? 14 : 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: visualData.accentColor.withValues(alpha: 0.45),
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: visualData.accentColor.withValues(alpha: 0.16),
            offset: const Offset(0, 6),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (visualData.headerText != null &&
              visualData.headerText!.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: visualData.accentColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${visualData.heroEmoji}  ${visualData.headerText!}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: widget.compact ? 15 : 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],
          if (!widget.compact) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.touch_app_rounded,
                  size: 14,
                  color: visualData.accentColor,
                ),
                const SizedBox(width: 4),
                Text(
                  'బొమ్మపై నొక్కి వినండి • Tap any card to hear',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: visualData.accentColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ] else
            const SizedBox(height: 8),
          _buildBody(),
          if (visualData.footerText != null &&
              visualData.footerText!.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                visualData.footerText!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (widget.visualData.type) {
      case VisualType.equation:
        return _buildEquation();
      case VisualType.shapes:
        return _buildShapes();
      case VisualType.compare:
        return _buildCompare();
      case VisualType.sequence:
        return _buildSequence();
      case VisualType.swatches:
        return _buildSwatches();
      case VisualType.pointer:
        return _buildPointer();
      case VisualType.tiles:
        return _buildTiles();
    }
  }

  Widget _buildTiles() {
    final visualData = widget.visualData;
    final items =
        widget.compact ? visualData.items.take(6).toList() : visualData.items;
    final palette = [
      const Color(0xFFFFF3E0),
      const Color(0xFFE8F5E9),
      const Color(0xFFE3F2FD),
      const Color(0xFFF3E5F5),
      const Color(0xFFFFFDE7),
      const Color(0xFFFCE4EC),
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        for (int i = 0; i < items.length; i++)
          _TappableCard(
            active: _activeIndex == i,
            accentColor: visualData.accentColor,
            onTap: () => _onTapItem(i, items[i]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              constraints: BoxConstraints(minWidth: widget.compact ? 84 : 92),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: _activeIndex == i
                    ? AppColors.starGold.withValues(alpha: 0.3)
                    : (items[i].color ?? palette[i % palette.length]),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _activeIndex == i
                      ? AppColors.starGoldDark
                      : visualData.accentColor.withValues(alpha: 0.25),
                  width: _activeIndex == i ? 2.5 : 1.5,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    items[i].emoji,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: widget.compact ? 26 : 30),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    items[i].label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: widget.compact ? 14 : 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  if (items[i].subLabel.isNotEmpty)
                    Text(
                      items[i].subLabel,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: widget.compact ? 12 : 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textMuted,
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildEquation() {
    final visualData = widget.visualData;
    final active = _activeIndex == -1;
    return _TappableCard(
      active: active,
      accentColor: visualData.accentColor,
      onTap: _onTapEquation,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: active
              ? AppColors.starGold.withValues(alpha: 0.22)
              : visualData.accentColor.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
          border: active
              ? Border.all(color: AppColors.starGoldDark, width: 2.5)
              : null,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _equationBox(visualData.equationLeft ?? '', Colors.white),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  visualData.equationOperator ?? '+',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w900,
                    color: visualData.accentColor,
                  ),
                ),
              ),
              _equationBox(visualData.equationRight ?? '', Colors.white),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '=',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              _equationBox(
                visualData.equationResult ?? '',
                AppColors.starGold.withValues(alpha: 0.45),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _equationBox(String text, Color bg) {
    return Container(
      constraints: const BoxConstraints(minWidth: 74, minHeight: 74),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: widget.visualData.accentColor.withValues(alpha: 0.35),
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: AppColors.textDark,
            height: 1.3,
          ),
        ),
      ),
    );
  }

  Widget _buildShapes() {
    final visualData = widget.visualData;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        for (int i = 0; i < visualData.items.length; i++)
          _TappableCard(
            active: _activeIndex == i,
            accentColor: visualData.items[i].color ?? visualData.accentColor,
            onTap: () => _onTapItem(i, visualData.items[i]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              width: widget.compact ? 92 : 98,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _activeIndex == i
                    ? AppColors.starGold.withValues(alpha: 0.25)
                    : (visualData.items[i].color ?? visualData.accentColor)
                        .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _activeIndex == i
                      ? AppColors.starGoldDark
                      : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  ShapeIcon(
                    shapeKey: visualData.items[i].shapeKey ?? 'circle',
                    color: visualData.items[i].color ?? visualData.accentColor,
                    size: widget.compact ? 44 : 54,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    visualData.items[i].label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: AppColors.textDark,
                    ),
                  ),
                  if (visualData.items[i].subLabel.isNotEmpty)
                    Text(
                      visualData.items[i].subLabel,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCompare() {
    final visualData = widget.visualData;
    return Row(
      children: [
        for (int i = 0; i < visualData.items.length; i++) ...[
          if (i > 0)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                'VS',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          Expanded(
            child: _TappableCard(
              active: _activeIndex == i,
              accentColor: visualData.accentColor,
              onTap: () => _onTapItem(i, visualData.items[i]),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                decoration: BoxDecoration(
                  color: _activeIndex == i
                      ? AppColors.starGold.withValues(alpha: 0.25)
                      : (visualData.items[i].color ?? AppColors.background),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _activeIndex == i
                        ? AppColors.starGoldDark
                        : visualData.accentColor.withValues(alpha: 0.3),
                    width: _activeIndex == i ? 3 : 2,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      visualData.items[i].emoji,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 34 * visualData.items[i].emojiScale,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      visualData.items[i].label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textDark,
                      ),
                    ),
                    if (visualData.items[i].subLabel.isNotEmpty)
                      Text(
                        visualData.items[i].subLabel,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textMuted,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSequence() {
    final visualData = widget.visualData;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < visualData.items.length; i++) ...[
          if (i > 0)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.maths,
                size: 26,
              ),
            ),
          Expanded(
            child: _TappableCard(
              active: _activeIndex == i,
              accentColor: visualData.accentColor,
              onTap: () => _onTapItem(i, visualData.items[i]),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
                decoration: BoxDecoration(
                  color: _activeIndex == i
                      ? AppColors.starGold.withValues(alpha: 0.35)
                      : (visualData.items[i].color ?? Colors.amber.shade100),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _activeIndex == i
                        ? AppColors.starGoldDark
                        : (i == 1
                            ? AppColors.maths
                            : visualData.accentColor.withValues(alpha: 0.25)),
                    width: i == 1 || _activeIndex == i ? 3 : 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      visualData.items[i].emoji,
                      style: TextStyle(fontSize: i == 1 ? 40 : 32),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      visualData.items[i].label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      visualData.items[i].subLabel,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSwatches() {
    final visualData = widget.visualData;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        for (int i = 0; i < visualData.items.length; i++)
          _TappableCard(
            active: _activeIndex == i,
            accentColor: visualData.items[i].color ?? AppColors.primary,
            onTap: () => _onTapItem(i, visualData.items[i]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              width: widget.compact ? 92 : 98,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _activeIndex == i
                    ? AppColors.starGold.withValues(alpha: 0.25)
                    : (visualData.items[i].color ?? AppColors.primary)
                        .withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _activeIndex == i
                      ? AppColors.starGoldDark
                      : (visualData.items[i].color ?? AppColors.primary)
                          .withValues(alpha: 0.5),
                  width: _activeIndex == i ? 3 : 2,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: visualData.items[i].color ?? AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: Center(
                      child: Text(
                        visualData.items[i].emoji,
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    visualData.items[i].label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    visualData.items[i].subLabel,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPointer() {
    final visualData = widget.visualData;
    return Column(
      children: [
        for (int i = 0; i < visualData.items.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _TappableCard(
              active: _activeIndex == i,
              accentColor: visualData.accentColor,
              onTap: () => _onTapItem(i, visualData.items[i]),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                decoration: BoxDecoration(
                  color: _activeIndex == i
                      ? AppColors.starGold.withValues(alpha: 0.25)
                      : (visualData.items[i].color ?? AppColors.background),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _activeIndex == i
                        ? AppColors.starGoldDark
                        : visualData.accentColor.withValues(alpha: 0.3),
                    width: _activeIndex == i ? 3 : 2,
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      visualData.items[i].emoji,
                      style: const TextStyle(fontSize: 28),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            visualData.items[i].label,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              color: AppColors.textDark,
                            ),
                          ),
                          Text(
                            visualData.items[i].subLabel,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.volume_up_rounded,
                      size: 20,
                      color: visualData.accentColor.withValues(alpha: 0.65),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _TappableCard extends StatelessWidget {
  final bool active;
  final Color accentColor;
  final VoidCallback onTap;
  final Widget child;

  const _TappableCard({
    required this.active,
    required this.accentColor,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: active ? 1.07 : 1.0,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutBack,
        child: child,
      ),
    );
  }
}
