import 'package:material_ui/material_ui.dart';

import '../data/topics.dart';
import '../models/topic.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import '../widgets/star_badge.dart';
import 'lesson_screen.dart';

/// Screen 3: Topic List — shows all topics for a class/subject with star status.
class TopicListScreen extends StatelessWidget {
  final ProgressService progressService;
  final String classLevel;
  final SubjectInfo subject;

  const TopicListScreen({
    super.key,
    required this.progressService,
    required this.classLevel,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    final topics = topicsFor(classLevel: classLevel, subject: subject.name);

    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final completed =
            topics.where((t) => progressService.isCompleted(t.id)).length;

        return Scaffold(
          appBar: AppBar(
            title: Text('${subject.emoji} ${subject.name}'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: StarBadge(stars: progressService.totalStars),
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: subject.lightBackground,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: subject.color.withValues(alpha: 0.45),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(subject.emoji, style: const TextStyle(fontSize: 36)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$classLevel • ${subject.teluguName}',
                              style: TextStyle(
                                color: subject.color,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '$completed of ${topics.length} topics completed ⭐',
                              style: const TextStyle(
                                color: AppColors.textDark,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                for (int i = 0; i < topics.length; i++)
                  _TopicCardTile(
                    index: i,
                    topic: topics[i],
                    subjectColor: subject.color,
                    completed: progressService.isCompleted(topics[i].id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => LessonScreen(
                          progressService: progressService,
                          topics: topics,
                          initialIndex: i,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TopicCardTile extends StatelessWidget {
  final int index;
  final Topic topic;
  final Color subjectColor;
  final bool completed;
  final VoidCallback onTap;

  const _TopicCardTile({
    required this.index,
    required this.topic,
    required this.subjectColor,
    required this.completed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: completed
                    ? AppColors.starGoldDark
                    : subjectColor.withValues(alpha: 0.35),
                width: completed ? 2.5 : 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: (completed ? AppColors.starGoldDark : subjectColor)
                      .withValues(alpha: 0.16),
                  offset: const Offset(0, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: subjectColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Center(
                    child: Text(
                      topic.visualData.heroEmoji,
                      style: const TextStyle(fontSize: 30),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${index + 1}. ${topic.titleEn}',
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        topic.titleTe,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: subjectColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: completed
                        ? AppColors.starGold.withValues(alpha: 0.25)
                        : Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    completed ? Icons.star_rounded : Icons.star_outline_rounded,
                    color: completed
                        ? AppColors.starGoldDark
                        : Colors.grey.shade400,
                    size: 32,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
