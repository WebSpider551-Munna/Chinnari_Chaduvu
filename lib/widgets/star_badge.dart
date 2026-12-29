import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Gold star pill counter displayed in headers and home screen.
class StarBadge extends StatelessWidget {
  final int stars;
  final String? label;
  final VoidCallback? onTap;

  const StarBadge({
    super.key,
    required this.stars,
    this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.starGold,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.starGoldDark, width: 2),
        boxShadow: const [
          BoxShadow(
            color: AppColors.starGoldDark,
            offset: Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('⭐', style: TextStyle(fontSize: 20)),
          const SizedBox(width: 6),
          Text(
            label == null ? '$stars' : '$label: $stars',
            style: const TextStyle(
              color: AppColors.textDark,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) return pill;
    return GestureDetector(onTap: onTap, child: pill);
  }
}
