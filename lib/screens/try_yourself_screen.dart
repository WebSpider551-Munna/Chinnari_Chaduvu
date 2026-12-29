import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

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

/// Screen 5: Try Yourself — 1 picture question, confetti + flying star + chime
/// on correct answer, gentle shake + retry boop + "Malli try chey" on wrong.
class TryYourselfScreen extends StatefulWidget {
  final ProgressService progressService;
  final List<Topic> topics;
  final int currentIndex;
  final void Function(int nextIndex)? onSelectTopicIndex;

  const TryYourselfScreen({
    super.key,
    required this.progressService,
    required this.topics,
    required this.currentIndex,
    this.onSelectTopicIndex,
  });

  @override
  State<TryYourselfScreen> createState() => _TryYourselfScreenState();
}

class _TryYourselfScreenState extends State<TryYourselfScreen>
    with TickerProviderStateMixin {
  String? _selectedOptionId;
  bool _isCorrect = false;
  bool _earnedNewStar = false;
  bool _showRetryBanner = false;

  late final AnimationController _shakeController;
  late final AnimationController _starFlyController;

  Topic get _topic => widget.topics[widget.currentIndex];

  @override
  void initState() {
    super.initState();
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
    if (_isCorrect) return;

    final correct = option.id == _topic.correctAnswer;
    setState(() {
      _selectedOptionId = option.id;
      _isCorrect = correct;
      _showRetryBanner = !correct;
    });

    if (correct) {
      final newStar =
          await widget.progressService.markTopicCompleted(_topic.id);
      if (mounted) {
        setState(() => _earnedNewStar = newStar);
        _starFlyController.forward(from: 0);
      }
      SoundService.instance.playSuccess();
      await TtsService.instance.speak(
        newStar
            ? 'శభాష్! చాలా బాగుంది! నీకు ఒక స్టార్ వచ్చింది!'
            : 'శభాష్! మళ్ళీ సరైన సమాధానం చెప్పావు!',
      );
    } else {
      _shakeController.forward(from: 0);
      SoundService.instance.playRetry();
      await TtsService.instance.speak('మళ్ళీ ట్రై చెయ్! నువ్వు చేయగలవు!');
    }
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
    final hasNext = widget.currentIndex < widget.topics.length - 1;

    return ListenableBuilder(
      listenable: widget.progressService,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Try Yourself ⭐'),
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
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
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
                      const SizedBox(height: 16),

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
                              topic.practiceQuestion,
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
                                TtsService.instance
                                    .speak(topic.practiceQuestion);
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
                      const SizedBox(height: 22),

                      // Big picture MCQ options with shake animation on wrong pick
                      ...topic.options.map((option) {
                        final isSelected = _selectedOptionId == option.id;
                        final isRightAnswer =
                            option.id == topic.correctAnswer && _isCorrect;
                        final isWrongSelected = isSelected && !_isCorrect;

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
                                constraints: const BoxConstraints(minHeight: 78),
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
                                      const Text(
                                        '✅',
                                        style: TextStyle(fontSize: 28),
                                      )
                                    else if (isWrongSelected)
                                      const Text(
                                        '🔄',
                                        style: TextStyle(fontSize: 26),
                                      ),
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

                      const SizedBox(height: 10),

                      // Wrong feedback banner: "Malli try chey"
                      if (_showRetryBanner && !_isCorrect)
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
                                Text('😊', style: TextStyle(fontSize: 32)),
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

                      // Correct celebration banner + star
                      if (_isCorrect) ...[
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
                              const Text('🎉⭐🎉',
                                  style: TextStyle(fontSize: 42)),
                              const SizedBox(height: 6),
                              const Text(
                                'Shabash! చాలా బాగుంది!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.textDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _earnedNewStar
                                    ? 'You earned +1 My Star! ⭐'
                                    : 'Great job revising this topic! ⭐',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        BigButton(
                          emoji: hasNext ? '➡️' : '📚',
                          label: hasNext ? 'Next Topic' : 'Back to Topics',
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

              // Confetti overlay on correct answer
              Positioned.fill(
                child: ConfettiOverlay(play: _isCorrect),
              ),

              // Flying star animation arcing into top-right StarBadge
              if (_isCorrect)
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _starFlyController,
                      builder: (context, _) {
                        final t = Curves.easeInOutCubic
                            .transform(_starFlyController.value);
                        if (t <= 0 || t >= 1) return const SizedBox.shrink();
                        final alignX = 0.0 + (0.85 * t);
                        final alignY = 0.35 - (1.28 * t) - 0.25 * math.sin(t * math.pi);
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
