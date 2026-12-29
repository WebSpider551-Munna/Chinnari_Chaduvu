import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../theme/app_theme.dart';
import 'shape_painter.dart';

/// Colourful infographic card rendering emojis, vector shapes, equations,
/// comparisons, number sequences, and colour swatches from TopicVisualData.
class InfographicCard extends StatelessWidget {
  final TopicVisualData visualData;
  final bool compact;

  const InfographicCard({
    super.key,
    required this.visualData,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 14 : 18),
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
                  fontSize: compact ? 15 : 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],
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
    switch (visualData.type) {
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
    final items = compact ? visualData.items.take(6).toList() : visualData.items;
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
          Container(
            constraints: BoxConstraints(minWidth: compact ? 84 : 92),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: items[i].color ?? palette[i % palette.length],
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: visualData.accentColor.withValues(alpha: 0.25),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  items[i].emoji,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: compact ? 26 : 30),
                ),
                const SizedBox(height: 4),
                Text(
                  items[i].label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: compact ? 14 : 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                if (items[i].subLabel.isNotEmpty)
                  Text(
                    items[i].subLabel,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: compact ? 12 : 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildEquation() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: visualData.accentColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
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
          color: visualData.accentColor.withValues(alpha: 0.35),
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
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: visualData.items.map((item) {
        final color = item.color ?? visualData.accentColor;
        return Container(
          width: compact ? 92 : 98,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              ShapeIcon(
                shapeKey: item.shapeKey ?? 'circle',
                color: color,
                size: compact ? 44 : 54,
              ),
              const SizedBox(height: 6),
              Text(
                item.label,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: AppColors.textDark,
                ),
              ),
              if (item.subLabel.isNotEmpty)
                Text(
                  item.subLabel,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCompare() {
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
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
              decoration: BoxDecoration(
                color: visualData.items[i].color ?? AppColors.background,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: visualData.accentColor.withValues(alpha: 0.3),
                  width: 2,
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
        ],
      ],
    );
  }

  Widget _buildSequence() {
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
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
              decoration: BoxDecoration(
                color: visualData.items[i].color ?? Colors.amber.shade100,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: i == 1
                      ? AppColors.maths
                      : visualData.accentColor.withValues(alpha: 0.25),
                  width: i == 1 ? 3 : 1.5,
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
        ],
      ],
    );
  }

  Widget _buildSwatches() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: visualData.items.map((item) {
        final swatchColor = item.color ?? AppColors.primary;
        return Container(
          width: compact ? 92 : 98,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: swatchColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: swatchColor.withValues(alpha: 0.5), width: 2),
          ),
          child: Column(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: swatchColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: Center(
                  child: Text(item.emoji, style: const TextStyle(fontSize: 20)),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                item.subLabel,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPointer() {
    return Column(
      children: visualData.items.map((item) {
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            color: item.color ?? AppColors.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: visualData.accentColor.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Row(
            children: [
              Text(item.emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.label,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      item.subLabel,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
