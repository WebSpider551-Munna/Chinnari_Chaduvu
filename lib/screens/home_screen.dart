import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import '../widgets/mute_button.dart';
import '../widgets/parent_gate_dialog.dart';
import '../widgets/profile_switcher_bar.dart';
import '../widgets/star_badge.dart';
import 'ask_ai_screen.dart';
import 'parent_screen.dart';
import 'stickers_screen.dart';
import 'subjects_screen.dart';

class HomeScreen extends StatelessWidget {
  final ProgressService progressService;

  const HomeScreen({
    super.key,
    required this.progressService,
  });

  static const int totalTopics = 42;

  Future<void> _selectClass(
    BuildContext context,
    String classLevel,
  ) async {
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
        builder: (_) => ParentScreen(
          progressService: progressService,
        ),
      ),
    );
  }

  void _openStickers(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => StickersScreen(
          progressService: progressService,
        ),
      ),
    );
  }

  void _openAskAi(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AskAiScreen(
          progressService: progressService,
        ),
      ),
    );
  }

  void _handleNavigation(
    BuildContext context,
    int index,
  ) {
    switch (index) {
      case 0:
        // Already on Home.
        break;
      case 1:
        _selectClass(
          context,
          progressService.selectedClass,
        );
        break;
      case 2:
        _openStickers(context);
        break;
      case 3:
        _openParentScreen(context);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final profile = progressService.activeProfile;
        final stars = progressService.totalStars;
        final streak = progressService.currentStreak;
        final completed = progressService.completedTopicIds.length;

        final progress = (completed / totalTopics)
            .clamp(0.0, 1.0)
            .toDouble();

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                20, 18, 20, 28,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADER
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: AppColors.peach,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Center(
                                child: Text(
                                  '🦁',
                                  style: TextStyle(fontSize: 27),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'STUDY BUDDY',
                                    style: TextStyle(
                                      fontSize: 11,
                                      letterSpacing: 1.5,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.textMuted,
                                    ),
                                  ),
                                  Text(
                                    'Learn with fun!',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      MuteButton(
                        progressService: progressService,
                      ),
                      const SizedBox(width: 8),
                      StarBadge(
                        stars: stars,
                        label: 'Stars',
                        onTap: () => _openStickers(context),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // PROFILE
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'HELLO, ${profile.name.toUpperCase()}!',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.primaryDark,
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Ready to learn today?',
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'కొత్త విషయాలు నేర్చుకుందామా?',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          color: AppColors.mint,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        padding: const EdgeInsets.all(7),
                        child: Image.asset(
                          'assets/images/app_logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // PROFILE SWITCHER
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ProfileSwitcherBar(
                      progressService: progressService,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // LEARNING PROGRESS CARD
                  _ProgressCard(
                    completed: completed,
                    total: totalTopics,
                    progress: progress,
                    streak: streak,
                  ),

                  const SizedBox(height: 28),

                  // CLASS SECTION
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Choose your class',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'మీ తరగతి',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: _ClassCard(
                          title: 'UKG',
                          subtitle: 'Fun first lessons',
                          telugu: 'చిట్టి సింహం సరదా పాఠాలు',
                          illustration: '🧸',
                          background: AppColors.mint,
                          foreground: const Color(0xFF24765C),
                          onTap: () => _selectClass(
                            context,
                            ClassLevels.ukg,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ClassCard(
                          title: 'Class 1',
                          subtitle: 'Explore and learn',
                          telugu: 'మొదటి తరగతి పాఠాలు',
                          illustration: '🚀',
                          background: AppColors.sky,
                          foreground: const Color(0xFF28639C),
                          onTap: () => _selectClass(
                            context,
                            ClassLevels.class1,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // QUICK ACTIONS
                  const Text(
                    'Explore more',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                      color: AppColors.textDark,
                    ),
                  ),

                  const SizedBox(height: 14),

                  _ActionCard(
                    title: 'Ask your Study Buddy',
                    subtitle: 'Ask questions in Telugu or English',
                    icon: Icons.auto_awesome_rounded,
                    background: AppColors.lavender,
                    iconColor: AppColors.askAi,
                    onTap: () => _openAskAi(context),
                  ),

                  const SizedBox(height: 12),

                  _ActionCard(
                    title: 'My Stickers & Rewards',
                    subtitle: 'See your stars and jungle stickers',
                    icon: Icons.emoji_events_rounded,
                    background: AppColors.peach,
                    iconColor: AppColors.primaryDark,
                    onTap: () => _openStickers(context),
                  ),

                  const SizedBox(height: 12),

                  _ActionCard(
                    title: 'Parent Insights',
                    subtitle: 'Learning progress and family settings',
                    icon: Icons.family_restroom_rounded,
                    background: const Color(0xFFF0EAE3),
                    iconColor: AppColors.parent,
                    onTap: () => _openParentScreen(context),
                  ),

                  const SizedBox(height: 20),

                  // FOOTER
                  Center(
                    child: Text(
                      'Little steps, big discoveries!',
                      style: TextStyle(
                        color: AppColors.textMuted.withValues(alpha: 0.8),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // BOTTOM NAVIGATION
          bottomNavigationBar: NavigationBar(
            selectedIndex: 0,
            onDestinationSelected: (index) {
              _handleNavigation(context, index);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book_rounded),
                label: 'Learn',
              ),
              NavigationDestination(
                icon: Icon(Icons.emoji_events_outlined),
                selectedIcon: Icon(Icons.emoji_events_rounded),
                label: 'Rewards',
              ),
              NavigationDestination(
                icon: Icon(Icons.lock_outline_rounded),
                selectedIcon: Icon(Icons.family_restroom_rounded),
                label: 'Parents',
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================
// LEARNING PROGRESS CARD
// ============================================================

class _ProgressCard extends StatelessWidget {
  final int completed;
  final int total;
  final double progress;
  final int streak;

  const _ProgressCard({
    required this.completed,
    required this.total,
    required this.progress,
    required this.streak,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0D7),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xFFF5E1C3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Your learning journey',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'OVERALL',
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textDark,
                  height: 1,
                ),
              ),
              const SizedBox(width: 8),
              const Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Text(
                  'completed',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 11,
              backgroundColor: AppColors.progressTrack,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primary,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: Text(
                  '$completed of $total topics completed',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Icon(
                Icons.local_fire_department_rounded,
                color: AppColors.streakFlame,
                size: 19,
              ),
              Text(
                ' $streak day streak',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CLASS CARD
// ============================================================

class _ClassCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String telugu;
  final String illustration;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;

  const _ClassCard({
    required this.title,
    required this.subtitle,
    required this.telugu,
    required this.illustration,
    required this.background,
    required this.foreground,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(23),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(23),
        child: Container(
          constraints: const BoxConstraints(minHeight: 190),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            border: Border.all(
              color: foreground.withValues(alpha: 0.12),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  illustration,
                  style: const TextStyle(fontSize: 39),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  color: foreground,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: foreground,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                telugu,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: foreground.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Start learning',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: foreground,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: foreground,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// QUICK ACTION CARD
// ============================================================

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color background;
  final Color iconColor;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.background,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 49,
                height: 49,
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 26,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
