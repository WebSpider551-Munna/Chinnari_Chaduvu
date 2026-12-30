import 'package:material_ui/material_ui.dart';

import '../data/topics.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import '../widgets/big_button.dart';
import '../widgets/parent_gate_dialog.dart';
import '../widgets/voice_controls.dart';

/// Screen 7: Parent Screen — completed topics, stars, subject progress bars,
/// sound/voice settings, and parent-gated reset.
class ParentScreen extends StatelessWidget {
  final ProgressService progressService;

  const ParentScreen({super.key, required this.progressService});

  Future<void> _confirmReset(BuildContext context) async {
    final gatePassed = await ParentGateDialog.show(
      context,
      title: 'Confirm Reset 🔒',
      subtitle: 'Solve this sum to allow resetting all stars & progress:',
    );
    if (!gatePassed || !context.mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'Reset Progress?',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        content: const Text(
          'This will clear all earned stars and completed topics on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.retry),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await progressService.resetAllProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final totalTopics = allTopics.length;
        final completedTopics = allTopics
            .where((t) => progressService.isCompleted(t.id))
            .toList();
        final completedCount = completedTopics.length;
        final stars = progressService.totalStars;
        final pct = totalTopics == 0
            ? 0
            : ((completedCount / totalTopics) * 100).round();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Parent Screen 📊'),
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
              children: [
                // Summary KPI row
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        emoji: '⭐',
                        label: 'Stars',
                        value: '$stars',
                        color: AppColors.starGoldDark,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatCard(
                        emoji: '🔥',
                        label: 'Streak',
                        value: '${progressService.currentStreak}d',
                        color: AppColors.streakFlame,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatCard(
                        emoji: '✅',
                        label: 'Done',
                        value: '$completedCount/$totalTopics',
                        color: AppColors.success,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _StatCard(
                        emoji: '📈',
                        label: 'Progress',
                        value: '$pct%',
                        color: AppColors.class1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Audio & Voice Settings
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.blueGrey.shade100, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Sound & Voice Settings',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text(
                          'Sounds & Voice Narration',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        subtitle: const Text(
                          'Toggle tap chimes, rewards, and read-aloud voice',
                        ),
                        value: progressService.soundEnabled,
                        activeThumbColor: AppColors.success,
                        onChanged: (val) =>
                            progressService.setSoundEnabled(val),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text(
                          'Auto-Read Lessons',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        subtitle: const Text(
                          'Start reading aloud automatically with line highlighting',
                        ),
                        value: progressService.autoRead,
                        activeThumbColor: AppColors.primary,
                        onChanged: (val) => progressService.setAutoRead(val),
                      ),
                      const SizedBox(height: 8),
                      VoiceControls(
                        progressService: progressService,
                        showAutoRead: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Overall progress bar
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.blueGrey.shade100, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Subject-wise Progress (All Topics)',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ...appSubjects.map((subject) {
                        final subjectTopics = allTopics
                            .where((t) => t.subject == subject.name)
                            .toList();
                        final done = subjectTopics
                            .where((t) => progressService.isCompleted(t.id))
                            .length;
                        final ratio = subjectTopics.isEmpty
                            ? 0.0
                            : done / subjectTopics.length;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${subject.emoji} ${subject.name} (${subject.teluguName})',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  Text(
                                    '$done/${subjectTopics.length}',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: subject.color,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: ratio,
                                  minHeight: 12,
                                  backgroundColor: subject.lightBackground,
                                  color: subject.color,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Completed topics list
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.blueGrey.shade100, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Completed Topics',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (completedTopics.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: Text(
                              'No topics completed yet.\nFinish a "Try Yourself" quiz to earn your first ⭐!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ),
                        )
                      else
                        ...completedTopics.map((topic) {
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Text(
                              topic.visualData.heroEmoji,
                              style: const TextStyle(fontSize: 28),
                            ),
                            title: Text(
                              topic.titleEn,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Text(
                              '${topic.classLevel} • ${topic.subject} • ${topic.titleTe}',
                              style: const TextStyle(fontSize: 13),
                            ),
                            trailing: const Icon(
                              Icons.star_rounded,
                              color: AppColors.starGoldDark,
                              size: 28,
                            ),
                          );
                        }),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Kid-safe note & reset button
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9F8EB),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Row(
                    children: [
                      Text('🛡️', style: TextStyle(fontSize: 26)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Kid-safe MVP: No ads, no login, no Firebase. All progress stays safely on this device.',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                BigButton(
                  icon: Icons.refresh_rounded,
                  label: 'Reset Progress',
                  color: AppColors.retry,
                  minHeight: 56,
                  fontSize: 18,
                  onPressed: completedCount > 0 || stars > 0
                      ? () => _confirmReset(context)
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String emoji;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.emoji,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.45), width: 2.5),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
