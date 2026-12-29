import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import '../widgets/big_button.dart';
import '../widgets/mute_button.dart';
import '../widgets/parent_gate_dialog.dart';
import '../widgets/star_badge.dart';
import 'ask_ai_screen.dart';
import 'parent_screen.dart';
import 'subjects_screen.dart';

/// Screen 1: Home — Choose UKG / Class 1, view My Stars, open Ask AI or Parent.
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
                            Text('🌈', style: TextStyle(fontSize: 26)),
                            SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                'చిన్నారి చదువు',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 20,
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
                        onTap: () => _openParentScreen(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Hero welcome banner with custom mascot icon
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFB74D), Color(0xFFFF8A65)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xFFE0703B),
                          offset: Offset(0, 6),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 92,
                          height: 92,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.12),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(21),
                            child: Image.asset(
                              'assets/images/app_logo.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Chinnari Chaduvu',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'సరదాగా తెలుగులో నేర్చుకుందాం!\nChoose your class to begin',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                          ),
                        ),
                        if (completedCount > 0) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '🎉 $completedCount topics completed!',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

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

                  // Big UKG & Class 1 buttons
                  BigButton(
                    emoji: '🧸',
                    label: 'UKG',
                    subLabel: 'చిన్న పిల్లల సరదా పాఠాలు',
                    color: AppColors.ukg,
                    minHeight: 88,
                    fontSize: 28,
                    onPressed: () => _selectClass(context, ClassLevels.ukg),
                  ),
                  const SizedBox(height: 16),
                  BigButton(
                    emoji: '🚀',
                    label: 'Class 1',
                    subLabel: 'మొదటి తరగతి పాఠాలు (CBSE)',
                    color: AppColors.class1,
                    minHeight: 88,
                    fontSize: 28,
                    onPressed: () => _selectClass(context, ClassLevels.class1),
                  ),
                  const SizedBox(height: 22),

                  // Ask AI & Parent row
                  BigButton(
                    emoji: '🎤',
                    label: 'Ask AI — ఏదైనా అడుగు',
                    subLabel: 'Voice or text answers in Telugu',
                    color: AppColors.askAi,
                    minHeight: 74,
                    fontSize: 21,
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
                    subLabel: 'Stars, Progress & Voice Settings',
                    color: AppColors.parent,
                    minHeight: 66,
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
