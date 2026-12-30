import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../services/progress_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import '../widgets/big_button.dart';
import '../widgets/infographic_card.dart';
import '../widgets/listen_button.dart';
import '../widgets/mute_button.dart';
import '../widgets/voice_controls.dart';
import 'try_yourself_screen.dart';

/// Screen 4: Lesson Screen — tap-to-hear infographic card, sentence-by-sentence
/// read-along highlighting, optional Auto-Read, bilingual TE/EN voice & speed
/// controls, 3-question mini-quiz button, and Previous/Next navigation.
class LessonScreen extends StatefulWidget {
  final ProgressService progressService;
  final List<Topic> topics;
  final int initialIndex;

  const LessonScreen({
    super.key,
    required this.progressService,
    required this.topics,
    required this.initialIndex,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  late int _currentIndex;
  bool _showEnglishHint = false;

  Topic get _topic => widget.topics[_currentIndex];

  List<String> get _explanationLines => _topic.explanationTe
      .split('\n')
      .map((l) => l.trim())
      .where((l) => l.isNotEmpty)
      .toList();

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, widget.topics.length - 1);
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeAutoRead());
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    super.dispose();
  }

  void _maybeAutoRead() {
    if (!mounted) return;
    if (!widget.progressService.autoRead ||
        !widget.progressService.soundEnabled) {
      return;
    }
    if (TtsService.instance.isTeluguSelected) {
      TtsService.instance.speakLines(_explanationLines);
    } else {
      TtsService.instance.speak('${_topic.titleEn}. ${_topic.explanationEn}');
    }
  }

  Future<void> _goToIndex(int index) async {
    await TtsService.instance.stop();
    setState(() {
      _currentIndex = index;
      _showEnglishHint = false;
    });
    _maybeAutoRead();
  }

  Future<void> _openQuiz() async {
    await TtsService.instance.stop();
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TryYourselfScreen(
          progressService: widget.progressService,
          topics: widget.topics,
          currentIndex: _currentIndex,
          onSelectTopicIndex: (nextIdx) {
            if (mounted && nextIdx >= 0 && nextIdx < widget.topics.length) {
              setState(() {
                _currentIndex = nextIdx;
                _showEnglishHint = false;
              });
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topic = _topic;
    final lines = _explanationLines;
    final hasPrev = _currentIndex > 0;
    final hasNext = _currentIndex < widget.topics.length - 1;

    return ListenableBuilder(
      listenable: Listenable.merge([widget.progressService, TtsService.instance]),
      builder: (context, _) {
        final completed = widget.progressService.isCompleted(topic.id);
        final activeLine = TtsService.instance.activeLineIndex;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Lesson ${_currentIndex + 1}/${widget.topics.length}',
            ),
            actions: [
              MuteButton(progressService: widget.progressService),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Icon(
                  completed ? Icons.star_rounded : Icons.star_outline_rounded,
                  color:
                      completed ? AppColors.starGoldDark : Colors.grey.shade400,
                  size: 30,
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    topic.titleEn,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    topic.titleTe,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: topic.visualData.accentColor,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Big colourful tap-to-hear infographic card
                  InfographicCard(visualData: topic.visualData),
                  const SizedBox(height: 16),

                  // Simple Telugu explanation with live read-along highlight
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color:
                            topic.visualData.accentColor.withValues(alpha: 0.35),
                        width: 2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '🦁 తెలుగులో సులభంగా:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textMuted,
                              ),
                            ),
                            TextButton.icon(
                              onPressed: () => setState(
                                () => _showEnglishHint = !_showEnglishHint,
                              ),
                              icon: Icon(
                                _showEnglishHint
                                    ? Icons.visibility_off_rounded
                                    : Icons.translate_rounded,
                                size: 18,
                              ),
                              label: Text(
                                _showEnglishHint ? 'Hide EN' : 'EN Hint',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        for (int i = 0; i < lines.length; i++)
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            margin: const EdgeInsets.only(bottom: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: activeLine == i
                                  ? AppColors.highlightYellow
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(14),
                              border: activeLine == i
                                  ? Border.all(
                                      color: AppColors.primary,
                                      width: 1.5,
                                    )
                                  : null,
                            ),
                            child: Text(
                              lines[i],
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textDark,
                                height: 1.48,
                              ),
                            ),
                          ),
                        if (_showEnglishHint) ...[
                          const Divider(height: 20),
                          Text(
                            topic.explanationEn,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMuted,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Bilingual TE/EN + Slow/Normal + Auto-Read controls
                  VoiceControls(
                    progressService: widget.progressService,
                    showAutoRead: true,
                  ),
                  const SizedBox(height: 12),

                  // TTS Listen button with read-along highlighting
                  ListenButton(
                    textToSpeak: '${topic.titleTe}. ${topic.explanationTe}',
                    linesToSpeak: lines,
                    englishText: '${topic.titleEn}. ${topic.explanationEn}',
                    color: topic.visualData.accentColor,
                  ),
                  const SizedBox(height: 12),

                  // Mini-Quiz button
                  BigButton(
                    emoji: '⭐',
                    label: completed
                        ? 'Play Mini-Quiz Again!'
                        : 'Try Yourself! (మినీ క్విజ్)',
                    color: AppColors.success,
                    minHeight: 68,
                    fontSize: 21,
                    onPressed: _openQuiz,
                  ),
                  const SizedBox(height: 16),

                  // Previous / Next controls
                  Row(
                    children: [
                      Expanded(
                        child: BigButton(
                          icon: Icons.arrow_back_rounded,
                          label: 'Previous',
                          color: hasPrev
                              ? AppColors.class1
                              : Colors.grey.shade400,
                          minHeight: 58,
                          fontSize: 18,
                          onPressed: hasPrev
                              ? () => _goToIndex(_currentIndex - 1)
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: BigButton(
                          icon: Icons.arrow_forward_rounded,
                          label: 'Next',
                          color: hasNext
                              ? AppColors.primary
                              : Colors.grey.shade400,
                          minHeight: 58,
                          fontSize: 18,
                          onPressed: hasNext
                              ? () => _goToIndex(_currentIndex + 1)
                              : null,
                        ),
                      ),
                    ],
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
