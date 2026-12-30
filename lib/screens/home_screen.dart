import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import '../widgets/big_button.dart';
import '../widgets/mute_button.dart';
import '../widgets/parent_gate_dialog.dart';
import '../widgets/profile_switcher_bar.dart';
import '../widgets/star_badge.dart';
import 'ask_ai_screen.dart';
import 'parent_screen.dart';
import 'stickers_screen.dart';
import 'subjects_screen.dart';

/// Screen 1: Home — Study Buddy ("Learn with fun") two lion cubs theme,
/// UKG / Class 1 picker, My Stars, Streak & Sticker Album, Ask AI, and Parent.
class HomeScreen extends StatelessWidget {
  final ProgressService progressService;

  const HomeScreen({super.key, required this.progressService});

  Future<void> _selectClass(BuildContext context, String classLevel) async {
    await progressService.setSelectedClass(classLevel);
    if (!context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SubjectsScreen(
          progressService: progressService,
          classLevel: classLevel,
        ),
      ),
    );
  }

  Future<void> _openParentScreen(BuildContext context) async {
    final allowed = await ParentGateDialog.show(context);
    if (!allowed || !context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ParentScreen(progressService: progressService),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final stars = progressService.totalStars;
        final streak = progressService.currentStreak;
        final completedCount = progressService.completedTopicIds.length;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Row(
                          children: [
                            Text('🦁', style: TextStyle(fontSize: 26)),
                            SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                'Study Buddy',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      MuteButton(progressService: progressService),
                      StarBadge(
                        stars: stars,
                        label: 'Stars',
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                StickersScreen(progressService: progressService),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ProfileSwitcherBar(progressService: progressService),
                  const SizedBox(height: 14),

                  // Hero banner with two cute lion cubs mascot
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFB74D), Color(0xFFFF8F00)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xFFD97200),
                          offset: Offset(0, 6),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 112,
                          height: 112,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(color: Colors.white, width: 3.5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.14),
                                blurRadius: 12,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Image.asset(
                              'assets/images/app_logo.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Study Buddy',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Learn with fun ✨\nసరదాగా తెలుగులో నేర్చుకుందాం!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.center,
                          children: [
                            _HeroPill(
                              text: '🔥 $streak day streak',
                            ),
                            if (completedCount > 0)
                              _HeroPill(
                                text: '🎉 $completedCount done',
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  const Text(
                    'మీ తరగతి ఎంచుకోండి (Choose Class)',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Big UKG & Class 1 buttons matched to the two lion cubs' scarf & cap!
                  BigButton(
                    emoji: '🧸',
                    label: 'UKG',
                    subLabel: 'చిట్టి సింహం సరదా పాఠాలు',
                    color: AppColors.ukg,
                    minHeight: 84,
                    fontSize: 28,
                    onPressed: () => _selectClass(context, ClassLevels.ukg),
                  ),
                  const SizedBox(height: 14),
                  BigButton(
                    emoji: '🚀',
                    label: 'Class 1',
                    subLabel: 'మొదటి తరగతి పాఠాలు (CBSE)',
                    color: AppColors.class1,
                    minHeight: 84,
                    fontSize: 28,
                    onPressed: () => _selectClass(context, ClassLevels.class1),
                  ),
                  const SizedBox(height: 20),

                  // Stickers & Streak + Ask AI + Parent buttons
                  BigButton(
                    emoji: '🏆',
                    label: 'My Stickers & Streak',
                    subLabel: 'Collect cute lion & jungle stickers!',
                    color: AppColors.primary,
                    minHeight: 68,
                    fontSize: 20,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            StickersScreen(progressService: progressService),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  BigButton(
                    emoji: '🎤',
                    label: 'Ask AI — ఏదైనా అడుగు',
                    subLabel: 'Voice or text answers in Telugu',
                    color: AppColors.askAi,
                    minHeight: 68,
                    fontSize: 20,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            AskAiScreen(progressService: progressService),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  BigButton(
                    emoji: '🔒',
                    label: 'Parent Screen',
                    subLabel: 'Stars, Streak, Progress & Settings',
                    color: AppColors.parent,
                    minHeight: 64,
                    fontSize: 19,
                    onPressed: () => _openParentScreen(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HeroPill extends StatelessWidget {
  final String text;

  const _HeroPill({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
