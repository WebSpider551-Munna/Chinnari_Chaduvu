import 'package:material_ui/material_ui.dart';

import '../data/stickers.dart';
import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import '../widgets/star_badge.dart';

/// Collectible Sticker Album & Daily Study Streak screen.
class StickersScreen extends StatelessWidget {
  final ProgressService progressService;

  const StickersScreen({super.key, required this.progressService});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final stars = progressService.totalStars;
        final streak = progressService.currentStreak;
        final bestStreak = progressService.bestStreak;
        final studiedToday = progressService.studiedToday;
        final next = nextStickerFor(stars);
        final unlockedCount = unlockedStickersFor(stars).length;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Stickers & Streak 🦁'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: StarBadge(stars: stars),
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
              children: [
                // Daily streak hero card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFB74D), Color(0xFFFF7043)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFFD9532F),
                        offset: Offset(0, 6),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Text('🔥', style: TextStyle(fontSize: 54)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$streak Day${streak == 1 ? '' : 's'} Streak!',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              studiedToday
                                  ? 'Awesome! Today’s goal is done! 🎉'
                                  : 'Finish 1 mini-quiz today to grow your streak!',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Best Streak: $bestStreak day${bestStreak == 1 ? '' : 's'}',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.92),
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Next sticker progress card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      width: 2,
                    ),
                  ),
                  child: next == null
                      ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('👑🎉', style: TextStyle(fontSize: 30)),
                            SizedBox(width: 10),
                            Text(
                              'All stickers unlocked! Roar, Super Buddy!',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                                color: AppColors.textDark,
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    'Next Sticker: ${next.emoji} ${next.title}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '$stars / ${next.requiredStars} ⭐',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: next.color,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: (stars / next.requiredStars).clamp(0.0, 1.0),
                                minHeight: 12,
                                backgroundColor: AppColors.background,
                                color: next.color,
                              ),
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 18),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'My Sticker Album',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '$unlockedCount/${allStickers.length} unlocked',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: allStickers.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.84,
                  ),
                  itemBuilder: (context, index) {
                    final sticker = allStickers[index];
                    final unlocked = stars >= sticker.requiredStars;
                    return GestureDetector(
                      onTap: () {
                        if (unlocked) {
                          SoundService.instance.playSuccess();
                          TtsService.instance.speak(
                            TtsService.instance.isTeluguSelected
                                ? sticker.titleTe
                                : sticker.title,
                          );
                        } else {
                          SoundService.instance.playTap();
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: unlocked
                              ? sticker.color.withValues(alpha: 0.16)
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: unlocked
                                ? sticker.color
                                : Colors.grey.shade400,
                            width: unlocked ? 2.5 : 1.5,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Opacity(
                              opacity: unlocked ? 1.0 : 0.35,
                              child: Text(
                                unlocked ? sticker.emoji : '🔒',
                                style: const TextStyle(fontSize: 34),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              sticker.title,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                color: unlocked
                                    ? AppColors.textDark
                                    : Colors.grey.shade600,
                              ),
                            ),
                            Text(
                              unlocked
                                  ? sticker.titleTe
                                  : '${sticker.requiredStars} ⭐',
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: unlocked
                                    ? AppColors.textMuted
                                    : Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
