import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/quiz_bank.dart';
import '../data/stickers.dart';
import '../models/topic.dart';
import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import '../widgets/big_button.dart';
import '../widgets/confetti_overlay.dart';
import '../widgets/mute_button.dart';
import '../widgets/shape_painter.dart';
import '../widgets/star_badge.dart';

/// Screen 5: Try Yourself — 3-question randomized mini-quiz!
/// Correct answer awards chime + buddy praise; finishing the mini-quiz plays
/// confetti, flies a star into My Stars, updates daily streak, and celebrates
/// newly unlocked stickers. Wrong answer shakes gently with "Malli try chey!".
class TryYourselfScreen extends StatefulWidget {
  final ProgressService progressService;
  final List<Topic> topics;
  final int currentIndex;
  final void Function(int nextIndex)? onSelectTopicIndex;
  final List<QuizQuestion>? questionsOverride;

  const TryYourselfScreen({
    super.key,
    required this.progressService,
    required this.topics,
    required this.currentIndex,
    this.onSelectTopicIndex,
    this.questionsOverride,
  });

  @override
  State<TryYourselfScreen> createState() => _TryYourselfScreenState();
}

class _TryYourselfScreenState extends State<TryYourselfScreen>
    with TickerProviderStateMixin {
  late final List<QuizQuestion> _questions;
  int _qIndex = 0;
  String? _selectedOptionId;
  bool _questionSolved = false;
  bool _quizFinished = false;
  bool _earnedNewStar = false;
  bool _showRetryBanner = false;
  StickerInfo? _unlockedSticker;

  late final AnimationController _shakeController;
  late final AnimationController _starFlyController;

  Topic get _topic => widget.topics[widget.currentIndex];
  QuizQuestion get _question => _questions[_qIndex];

  @override
  void initState() {
    super.initState();
    _questions = widget.questionsOverride ?? buildMiniQuizFor(_topic);
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _starFlyController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _starFlyController.dispose();
    TtsService.instance.stop();
    super.dispose();
  }

  Future<void> _onOptionTap(PracticeOption option) async {
    if (_questionSolved || _quizFinished) return;

    final correct = option.id == _question.correctAnswer;
    setState(() {
      _selectedOptionId = option.id;
      _questionSolved = correct;
      _showRetryBanner = !correct;
    });

    if (correct) {
      final isLast = _qIndex >= _questions.length - 1;
      SoundService.instance.playSuccess();

      if (isLast) {
        final prevStars = widget.progressService.totalStars;
        final newStar =
            await widget.progressService.markTopicCompleted(_topic.id);
        final nextStars = widget.progressService.totalStars;
        final newStickers = unlockedStickersFor(nextStars)
            .where((s) => s.requiredStars > prevStars)
            .toList();

        if (mounted) {
          setState(() {
            _quizFinished = true;
            _earnedNewStar = newStar;
            _unlockedSticker = newStickers.isNotEmpty ? newStickers.last : null;
          });
          _starFlyController.forward(from: 0);
        }
        await TtsService.instance.speak(
          newStar
              ? 'రోర్! శభాష్! నీకు ఒక కొత్త స్టార్ వచ్చింది!'
              : 'శభాష్! మినీ క్విజ్ పూర్తి చేసావు!',
        );
      } else {
        await TtsService.instance.speak('శభాష్! సరైన సమాధానం!');
      }
    } else {
      _shakeController.forward(from: 0);
      SoundService.instance.playRetry();
      await widget.progressService.recordWrongAttempt(_topic.id);
      await TtsService.instance.speak('మళ్ళీ ట్రై చెయ్! నువ్వు చేయగలవు!');
    }
  }

  void _nextQuestion() {
    SoundService.instance.playTap();
    setState(() {
      _qIndex++;
      _selectedOptionId = null;
      _questionSolved = false;
      _showRetryBanner = false;
    });
  }

  void _goNextTopic() {
    final nextIndex = widget.currentIndex + 1;
    if (nextIndex < widget.topics.length) {
      widget.onSelectTopicIndex?.call(nextIndex);
      Navigator.of(context).pop();
    } else {
      Navigator.of(context)
        ..pop()
        ..pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final topic = _topic;
    final question = _question;
    final hasNextTopic = widget.currentIndex < widget.topics.length - 1;
    final hasNextQuestion = _qIndex < _questions.length - 1;

    return ListenableBuilder(
      listenable: widget.progressService,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Mini-Quiz (${_qIndex + 1}/${_questions.length})'),
            actions: [
              MuteButton(progressService: widget.progressService),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: AnimatedBuilder(
                  animation: _starFlyController,
                  builder: (context, child) {
                    final bounce = _starFlyController.value > 0.72
                        ? 1.0 +
                            0.22 *
                                math.sin((_starFlyController.value - 0.72) /
                                    0.28 *
                                    math.pi)
                        : 1.0;
                    return Transform.scale(scale: bounce, child: child);
                  },
                  child: StarBadge(stars: widget.progressService.totalStars),
                ),
              ),
            ],
          ),
          body: Stack(
            children: [
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Mini-quiz progress dots
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_questions.length, (i) {
                          final active = i == _qIndex;
                          final done =
                              i < _qIndex || (_quizFinished && i == _qIndex);
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            width: active ? 28 : 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: done
                                  ? AppColors.success
                                  : (active
                                      ? AppColors.primary
                                      : Colors.amber.shade200),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 12),

                      // Topic pill
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: topic.visualData.accentColor
                                .withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${topic.visualData.heroEmoji} ${topic.titleEn}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Big question card
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: topic.visualData.accentColor
                                .withValues(alpha: 0.5),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: topic.visualData.accentColor
                                  .withValues(alpha: 0.18),
                              offset: const Offset(0, 6),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              question.question,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textDark,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextButton.icon(
                              onPressed: () {
                                SoundService.instance.playTap();
                                TtsService.instance.speak(question.question);
                              },
                              icon: const Icon(Icons.volume_up_rounded),
                              label: const Text(
                                'ప్రశ్న వినండి',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Big picture MCQ options
                      ...question.options.map((option) {
                        final isSelected = _selectedOptionId == option.id;
                        final isRightAnswer =
                            option.id == question.correctAnswer &&
                                _questionSolved;
                        final isWrongSelected = isSelected && !_questionSolved;

                        Color bg = Colors.white;
                        Color borderColor = topic.visualData.accentColor
                            .withValues(alpha: 0.35);
                        if (isRightAnswer) {
                          bg = const Color(0xFFE5F9EB);
                          borderColor = AppColors.success;
                        } else if (isWrongSelected) {
                          bg = const Color(0xFFFFECE7);
                          borderColor = AppColors.retry;
                        }

                        final card = Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Material(
                            color: bg,
                            borderRadius: BorderRadius.circular(24),
                            child: InkWell(
                              onTap: () => _onOptionTap(option),
                              borderRadius: BorderRadius.circular(24),
                              child: Container(
                                constraints: const BoxConstraints(minHeight: 76),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: borderColor,
                                    width: isSelected || isRightAnswer ? 3.5 : 2.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: borderColor.withValues(alpha: 0.25),
                                      offset: const Offset(0, 4),
                                      blurRadius: 0,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    if (option.shapeKey != null)
                                      ShapeIcon(
                                        shapeKey: option.shapeKey!,
                                        color: option.color ??
                                            topic.visualData.accentColor,
                                        size: 46,
                                      )
                                    else
                                      Text(
                                        option.emoji,
                                        style: const TextStyle(fontSize: 34),
                                      ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Text(
                                        option.label,
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w900,
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                    ),
                                    if (isRightAnswer)
                                      const Text('✅',
                                          style: TextStyle(fontSize: 28))
                                    else if (isWrongSelected)
                                      const Text('🔄',
                                          style: TextStyle(fontSize: 26)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );

                        if (!isWrongSelected) return card;

                        return AnimatedBuilder(
                          animation: _shakeController,
                          builder: (context, child) {
                            final dx = math.sin(
                                  _shakeController.value * math.pi * 6,
                                ) *
                                (1.0 - _shakeController.value) *
                                12.0;
                            return Transform.translate(
                              offset: Offset(dx, 0),
                              child: child,
                            );
                          },
                          child: card,
                        );
                      }),

                      const SizedBox(height: 8),

                      // Wrong feedback banner: "Malli try chey"
                      if (_showRetryBanner && !_questionSolved)
                        AnimatedBuilder(
                          animation: _shakeController,
                          builder: (context, child) {
                            final dx = math.sin(
                                  _shakeController.value * math.pi * 4,
                                ) *
                                (1.0 - _shakeController.value) *
                                8.0;
                            return Transform.translate(
                              offset: Offset(dx, 0),
                              child: child,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFEDE6),
                              borderRadius: BorderRadius.circular(22),
                              border:
                                  Border.all(color: AppColors.retry, width: 2.5),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('🦁', style: TextStyle(fontSize: 32)),
                                SizedBox(width: 12),
                                Flexible(
                                  child: Text(
                                    'Malli try chey!\nమళ్ళీ ప్రయత్నించు — నువ్వు చేయగలవు!',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.textDark,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      // Intermediate question solved -> Next Question
                      if (_questionSolved && !_quizFinished && hasNextQuestion) ...[
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5F9EB),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: AppColors.success, width: 2.5),
                          ),
                          child: const Text(
                            'Roar! Shabash! 🦁 చాలా బాగుంది!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        BigButton(
                          emoji: '➡️',
                          label: 'Next Question (${_qIndex + 2}/${_questions.length})',
                          color: AppColors.primary,
                          minHeight: 64,
                          fontSize: 20,
                          onPressed: _nextQuestion,
                        ),
                      ],

                      // Full mini-quiz finished celebration + star + sticker unlock
                      if (_quizFinished) ...[
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF8CC),
                            borderRadius: BorderRadius.circular(26),
                            border: Border.all(
                              color: AppColors.starGoldDark,
                              width: 3,
                            ),
                          ),
                          child: Column(
                            children: [
                              const Text('🦁🎉⭐🦁',
                                  style: TextStyle(fontSize: 40)),
                              const SizedBox(height: 6),
                              const Text(
                                'Roar! Shabash! చాలా బాగుంది!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.textDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _earnedNewStar
                                    ? 'You earned +1 My Star & kept your 🔥 streak!'
                                    : 'Great job revising this topic! ⭐',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textMuted,
                                ),
                              ),
                              if (_unlockedSticker != null) ...[
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: _unlockedSticker!.color,
                                      width: 2,
                                    ),
                                  ),
                                  child: Text(
                                    'New Sticker: ${_unlockedSticker!.emoji} ${_unlockedSticker!.title}!',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 15,
                                      color: _unlockedSticker!.color,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        BigButton(
                          emoji: hasNextTopic ? '➡️' : '📚',
                          label: hasNextTopic ? 'Next Topic' : 'Back to Topics',
                          color: AppColors.primary,
                          minHeight: 66,
                          fontSize: 21,
                          onPressed: _goNextTopic,
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              Positioned.fill(
                child: ConfettiOverlay(play: _quizFinished),
              ),

              if (_quizFinished)
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _starFlyController,
                      builder: (context, _) {
                        final t = Curves.easeInOutCubic
                            .transform(_starFlyController.value);
                        if (t <= 0 || t >= 1) return const SizedBox.shrink();
                        final alignX = 0.0 + (0.85 * t);
                        final alignY = 0.35 -
                            (1.28 * t) -
                            0.25 * math.sin(t * math.pi);
                        final scale = 1.6 - (0.9 * t);
                        final opacity = t > 0.85 ? (1.0 - t) / 0.15 : 1.0;
                        return Align(
                          alignment: Alignment(alignX, alignY),
                          child: Opacity(
                            opacity: opacity.clamp(0.0, 1.0),
                            child: Transform.scale(
                              scale: scale,
                              child: const Text(
                                '⭐',
                                style: TextStyle(fontSize: 48),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
