import 'package:material_ui/material_ui.dart';

import '../services/ask_ai_service.dart';
import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../services/stt_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import '../widgets/big_button.dart';
import '../widgets/infographic_card.dart';
import '../widgets/listen_button.dart';
import '../widgets/mute_button.dart';
import '../widgets/voice_controls.dart';
import 'lesson_screen.dart';

/// Screen 6: Ask AI — big mic button (speech_to_text) + text box,
/// starter chips + persisted Recent Questions row, offline math/tables/
/// before-after/compare/spelling engine, optional parent-locked HTTPS proxy
/// mode with offline fallback, and max 3-line simple Telugu answer card.
class AskAiScreen extends StatefulWidget {
  final ProgressService progressService;

  const AskAiScreen({super.key, required this.progressService});

  @override
  State<AskAiScreen> createState() => _AskAiScreenState();
}

class _AskAiScreenState extends State<AskAiScreen> {
  final TextEditingController _controller = TextEditingController();
  final AskAiService _aiService = AskAiService();
  final SttService _sttService = SttService();

  late AskAiAnswer _currentAnswer;
  bool _isListening = false;
  bool _isLoading = false;
  String? _micFeedback;

  @override
  void initState() {
    super.initState();
    _currentAnswer = _aiService.answerQuestion('');
  }

  @override
  void dispose() {
    _controller.dispose();
    _sttService.stopListening();
    TtsService.instance.stop();
    super.dispose();
  }

  Future<void> _submitQuery([String? overrideText]) async {
    final text = (overrideText ?? _controller.text).trim();
    if (overrideText != null) {
      _controller.text = overrideText;
    }
    await _sttService.stopListening();
    if (!mounted) return;
    FocusScope.of(context).unfocus();
    SoundService.instance.playTap();

    if (text.isNotEmpty) {
      await widget.progressService.addRecentQuestion(text);
    }

    final useOnline = widget.progressService.onlineAiEnabled &&
        widget.progressService.onlineAiProxyUrl.trim().isNotEmpty;

    if (useOnline && mounted) {
      setState(() => _isLoading = true);
    }

    final result = await _aiService.answerQuestionAsync(
      text,
      onlineEnabled: widget.progressService.onlineAiEnabled,
      proxyUrl: widget.progressService.onlineAiProxyUrl,
    );

    if (!mounted) return;
    setState(() {
      _isListening = false;
      _isLoading = false;
      _micFeedback = null;
      _currentAnswer = result;
    });
  }

  Future<void> _toggleMic() async {
    SoundService.instance.playTap();
    if (_isListening) {
      await _sttService.stopListening();
      setState(() => _isListening = false);
      if (_controller.text.trim().isNotEmpty) {
        await _submitQuery();
      }
      return;
    }

    await TtsService.instance.stop();
    setState(() {
      _isListening = true;
      _micFeedback = 'వింటున్నాను... మాట్లాడు చిన్నారి! 🎤';
    });

    final started = await _sttService.startListening(
      onResult: (words, isFinal) {
        if (!mounted) return;
        setState(() => _controller.text = words);
        if (isFinal && words.trim().isNotEmpty) {
          _submitQuery(words);
        }
      },
      onStatus: (status) {
        if (!mounted) return;
        if (status == 'done' || status == 'notListening') {
          setState(() => _isListening = false);
        }
      },
      onError: (err) {
        if (!mounted) return;
        setState(() {
          _isListening = false;
          _micFeedback = 'Mic unavailable ($err). Type your question below!';
        });
      },
    );

    if (!started && mounted) {
      setState(() {
        _isListening = false;
        _micFeedback =
            'Mic permission needed or voice input unavailable. Please type below!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final answer = _currentAnswer;

    return ListenableBuilder(
      listenable: widget.progressService,
      builder: (context, _) {
        final recent = widget.progressService.recentQuestions;
        final onlineOn = widget.progressService.onlineAiEnabled &&
            widget.progressService.onlineAiProxyUrl
                .trim()
                .toLowerCase()
                .startsWith('https://');

        return Scaffold(
          appBar: AppBar(
            title: const Text('Ask AI 🤖'),
            actions: [
              MuteButton(progressService: widget.progressService),
              const SizedBox(width: 6),
            ],
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Mode pill (Offline safe default / Optional parent proxy)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: onlineOn
                            ? AppColors.class1.withValues(alpha: 0.14)
                            : AppColors.success.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        onlineOn
                            ? '☁️ Online Proxy Mode (with Offline Fallback)'
                            : '🛡️ Offline Kid-Safe Mode',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: onlineOn
                              ? AppColors.class1
                              : AppColors.success,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Big circular mic button
                  Center(
                    child: GestureDetector(
                      onTap: _toggleMic,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        width: _isListening ? 124 : 110,
                        height: _isListening ? 124 : 110,
                        decoration: BoxDecoration(
                          color: _isListening ? AppColors.retry : AppColors.askAi,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _isListening
                                ? Colors.orange.shade200
                                : Colors.white,
                            width: 5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (_isListening
                                      ? AppColors.retry
                                      : AppColors.askAi)
                                  .withValues(alpha: 0.35),
                              blurRadius: _isListening ? 24 : 10,
                              spreadRadius: _isListening ? 6 : 2,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _isListening
                                  ? Icons.stop_rounded
                                  : Icons.mic_rounded,
                              color: Colors.white,
                              size: 46,
                            ),
                            Text(
                              _isListening ? 'Stop' : 'Speak',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _micFeedback ?? 'మైక్ నొక్కి అడుగు లేదా కింద టైప్ చేయి!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color:
                          _isListening ? AppColors.retry : AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Text input + Ask button
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          textInputAction: TextInputAction.search,
                          onSubmitted: (_) => _submitQuery(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'ఉదా: Table of 2, Spell Mango...',
                            prefixIcon: Icon(Icons.search_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 88,
                        child: BigButton(
                          label: 'అడుగు',
                          color: AppColors.askAi,
                          minHeight: 58,
                          fontSize: 17,
                          onPressed: _isLoading ? null : _submitQuery,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Starter prompt chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: AskAiService.starterSuggestions.map((chip) {
                      return ActionChip(
                        label: Text(
                          chip,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                        backgroundColor: Colors.white,
                        side: BorderSide(
                          color: AppColors.askAi.withValues(alpha: 0.4),
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                        onPressed: () => _submitQuery(chip),
                      );
                    }).toList(),
                  ),

                  // Recent Questions history row
                  if (recent.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '🕒 Recent Questions',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textMuted,
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              widget.progressService.clearRecentQuestions(),
                          child: const Text(
                            'Clear',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: recent.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, idx) {
                          final q = recent[idx];
                          return ActionChip(
                            avatar: const Icon(
                              Icons.history_rounded,
                              size: 16,
                              color: AppColors.primaryDark,
                            ),
                            label: Text(
                              q,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            backgroundColor: AppColors.highlightYellow
                                .withValues(alpha: 0.55),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            onPressed: () => _submitQuery(q),
                          );
                        },
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),

                  if (_isLoading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Center(child: CircularProgressIndicator()),
                    ),

                  // Answer card (max 3 lines simple Telugu + visual)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: AppColors.askAi.withValues(alpha: 0.4),
                        width: 2.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          answer.titleTe,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          answer.answerTe,
                          textAlign: TextAlign.center,
                          maxLines: 5,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                            height: 1.5,
                          ),
                        ),
                        if (answer.fromOnlineProxy) ...[
                          const SizedBox(height: 8),
                          const Text(
                            'Answered via parent-configured proxy',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        VoiceControls(progressService: widget.progressService),
                        const SizedBox(height: 12),
                        ListenButton(
                          textToSpeak: '${answer.titleTe}. ${answer.answerTe}',
                          englishText: answer.matchedTopic != null
                              ? '${answer.matchedTopic!.titleEn}. ${answer.matchedTopic!.explanationEn}'
                              : null,
                          color: AppColors.askAi,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Matching tap-to-hear visual card
                  InfographicCard(visualData: answer.visualData, compact: true),

                  if (answer.matchedTopic != null) ...[
                    const SizedBox(height: 14),
                    BigButton(
                      emoji: '📖',
                      label: 'Open Full Lesson: ${answer.matchedTopic!.titleEn}',
                      color: answer.matchedTopic!.visualData.accentColor,
                      minHeight: 62,
                      fontSize: 18,
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => LessonScreen(
                            progressService: widget.progressService,
                            topics: [answer.matchedTopic!],
                            initialIndex: 0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
