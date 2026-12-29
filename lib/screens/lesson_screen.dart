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

/// Screen 4: Lesson Screen — tap-to-hear infographic card, simple Telugu
/// explanation, bilingual TE/EN voice & speed controls, Listen button,
/// Try Yourself button, and Previous/Next navigation.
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

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, widget.topics.length - 1);
  }

  @override
  void dispose() {
    TtsService.instance.stop();
    super.dispose();
  }

  Future<void> _goToIndex(int index) async {
    await TtsService.instance.stop();
    setState(() {
      _currentIndex = index;
      _showEnglishHint = false;
    });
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
    final hasPrev = _currentIndex > 0;
    final hasNext = _currentIndex < widget.topics.length - 1;

    return ListenableBuilder(
      listenable: widget.progressService,
      builder: (context, _) {
        final completed = widget.progressService.isCompleted(topic.id);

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
                  color: completed ? AppColors.starGoldDark : Colors.grey.shade400,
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
                  // Topic heading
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

                  // Simple Telugu explanation box (2-3 lines)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: topic.visualData.accentColor.withValues(alpha: 0.35),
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
                              'తెలుగులో సులభంగా:',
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
                              label: Text(_showEnglishHint ? 'Hide EN' : 'EN Hint'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          topic.explanationTe,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                            height: 1.55,
                          ),
                        ),
                        if (_showEnglishHint) ...[
                          const Divider(height: 22),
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

                  // Bilingual TE/EN + Slow/Normal voice controls
                  VoiceControls(progressService: widget.progressService),
                  const SizedBox(height: 12),

                  // TTS Listen button
                  ListenButton(
                    textToSpeak: '${topic.titleTe}. ${topic.explanationTe}',
                    englishText: '${topic.titleEn}. ${topic.explanationEn}',
                    color: topic.visualData.accentColor,
                  ),
                  const SizedBox(height: 12),

                  // Try Yourself button
                  BigButton(
                    emoji: '⭐',
                    label: completed
                        ? 'Try Again! (మళ్ళీ ఆడదాం)'
                        : 'Try Yourself! (ప్రయత్నించు)',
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
                          onPressed:
                              hasPrev ? () => _goToIndex(_currentIndex - 1) : null,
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
                          onPressed:
                              hasNext ? () => _goToIndex(_currentIndex + 1) : null,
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
