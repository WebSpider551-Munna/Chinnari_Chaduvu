import 'package:material_ui/material_ui.dart';

import '../data/topics.dart';
import '../models/topic.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';
import '../widgets/big_button.dart';
import '../widgets/star_badge.dart';
import '../widgets/subject_card.dart';
import 'ask_ai_screen.dart';
import 'topic_list_screen.dart';

/// Screen 2: Subjects — Maths, English, EVS, Telugu, Hindi.
class SubjectsScreen extends StatefulWidget {
  final ProgressService progressService;
  final String classLevel;

  const SubjectsScreen({
    super.key,
    required this.progressService,
    required this.classLevel,
  });

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  late String _activeClass;

  @override
  void initState() {
    super.initState();
    _activeClass = widget.classLevel;
  }

  Future<void> _switchClass(String newClass) async {
    setState(() => _activeClass = newClass);
    await widget.progressService.setSelectedClass(newClass);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.progressService,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text('$_activeClass Subjects'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: StarBadge(stars: widget.progressService.totalStars),
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
              children: [
                // Quick class toggle
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.orange.shade100, width: 2),
                  ),
                  child: Row(
                    children: ClassLevels.selectable.map((level) {
                      final selected = _activeClass == level;
                      final color = level == ClassLevels.ukg
                          ? AppColors.ukg
                          : AppColors.class1;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => _switchClass(level),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: selected ? color : Colors.transparent,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              level == ClassLevels.ukg ? '🧸 UKG' : '🚀 Class 1',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: selected ? Colors.white : AppColors.textMuted,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'సబ్జెక్ట్ ఎంచుకోండి (Pick a Subject)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 14),
                ...appSubjects.map((subject) {
                  final list = topicsFor(
                    classLevel: _activeClass,
                    subject: subject.name,
                  );
                  final done = list
                      .where((t) => widget.progressService.isCompleted(t.id))
                      .length;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: SubjectCard(
                      subject: subject,
                      completedCount: done,
                      totalCount: list.length,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => TopicListScreen(
                            progressService: widget.progressService,
                            classLevel: _activeClass,
                            subject: subject,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 10),
                BigButton(
                  emoji: '🎤',
                  label: 'Ask AI Doubt!',
                  subLabel: 'మైక్ తో అడుగు లేదా టైప్ చేయి',
                  color: AppColors.askAi,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          AskAiScreen(progressService: widget.progressService),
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
