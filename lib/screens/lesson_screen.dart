import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import '../widgets/voice_controls.dart';
import 'try_yourself_screen.dart';

/// Subject-specific Phase 2 color tokens keeping LessonScreen aligned with
/// the Study Buddy Home and Subjects screens.
class _SubjectPalette {
  final List<Color> bannerGradient;
  final Color bannerBorder;
  final Color badgeBg;
  final Color badgeText;
  final Color accent;
  final Color accentLip;
  final Color titleColor;
  final Color trackColor;
  final String iconAsset;
  final bool roundIcon;

  const _SubjectPalette({
    required this.bannerGradient,
    required this.bannerBorder,
    required this.badgeBg,
    required this.badgeText,
    required this.accent,
    required this.accentLip,
    required this.titleColor,
    required this.trackColor,
    required this.iconAsset,
    this.roundIcon = false,
  });

  static _SubjectPalette forSubject(String subject) {
    switch (subject) {
      case 'English':
        return const _SubjectPalette(
          bannerGradient: [Color(0xFFEAF6FF), Color(0xFFC8E6FF)],
          bannerBorder: Color(0xFFA8D4F8),
          badgeBg: Color(0xFF9ED0FF),
          badgeText: Color(0xFF0E3F82),
          accent: Color(0xFF1976D2),
          accentLip: Color(0xFF0E55A0),
          titleColor: Color(0xFF154FA3),
          trackColor: Color(0xFFD2E7F9),
          iconAsset: 'assets/images/subject_english_icon.png',
        );
      case 'Telugu':
        return const _SubjectPalette(
          bannerGradient: [Color(0xFFFFF8DC), Color(0xFFFFE7A0)],
          bannerBorder: Color(0xFFEED381),
          badgeBg: Color(0xFFFBD86F),
          badgeText: Color(0xFF4E2A0E),
          accent: Color(0xFFF5A60A),
          accentLip: Color(0xFFCF7E00),
          titleColor: Color(0xFF4E2A0E),
          trackColor: Color(0xFFF2DEA0),
          iconAsset: 'assets/images/subject_telugu_icon.png',
        );
      case 'Hindi':
        return const _SubjectPalette(
          bannerGradient: [Color(0xFFFFF0F5), Color(0xFFFFD1E2)],
          bannerBorder: Color(0xFFF1B3C9),
          badgeBg: Color(0xFFFAAEC9),
          badgeText: Color(0xFF5B2334),
          accent: Color(0xFFEC3B72),
          accentLip: Color(0xFFBF2153),
          titleColor: Color(0xFF5B2334),
          trackColor: Color(0xFFF5D0DE),
          iconAsset: 'assets/images/subject_hindi_icon.png',
        );
      case 'EVS':
        return const _SubjectPalette(
          bannerGradient: [Color(0xFFE6FAEC), Color(0xFFC5F0D2)],
          bannerBorder: Color(0xFFABDFBC),
          badgeBg: Color(0xFF9FE4B6),
          badgeText: Color(0xFF134426),
          accent: Color(0xFF169E4B),
          accentLip: Color(0xFF0E7636),
          titleColor: Color(0xFF1B4D2E),
          trackColor: Color(0xFFC2E7CE),
          iconAsset: 'assets/images/subject_evs_icon.png',
          roundIcon: true,
        );
      case 'Maths':
      default:
        return const _SubjectPalette(
          bannerGradient: [Color(0xFFFFF4D6), Color(0xFFFFE5A6)],
          bannerBorder: Color(0xFFF2D28B),
          badgeBg: Color(0xFFFBE083),
          badgeText: Color(0xFF4E2A0E),
          accent: Color(0xFFFF8800),
          accentLip: Color(0xFFD06000),
          titleColor: Color(0xFF4E2A0E),
          trackColor: Color(0xFFF1DFB4),
          iconAsset: 'assets/images/subject_maths_icon.png',
        );
    }
  }
}

/// Pastel visual theme for each of the 5 "Let's Learn More!" mini infographic cards.
class _MiniCardStyle {
  final Color bg;
  final Color border;
  final Color activeBorder;
  final Color numberColor;

  const _MiniCardStyle({
    required this.bg,
    required this.border,
    required this.activeBorder,
    required this.numberColor,
  });
}

const List<_MiniCardStyle> _miniCardPalette = [
  _MiniCardStyle(
    bg: Color(0xFFFFF3E6),
    border: Color(0xFFF1D0AE),
    activeBorder: Color(0xFFE0533C),
    numberColor: Color(0xFFD92B20),
  ),
  _MiniCardStyle(
    bg: Color(0xFFE7F4FF),
    border: Color(0xFFB8DCFA),
    activeBorder: Color(0xFF3E9BF0),
    numberColor: Color(0xFF1565C0),
  ),
  _MiniCardStyle(
    bg: Color(0xFFE8F8EC),
    border: Color(0xFFBCE4C6),
    activeBorder: Color(0xFF39B55C),
    numberColor: Color(0xFF1E8E3E),
  ),
  _MiniCardStyle(
    bg: Color(0xFFF3ECFF),
    border: Color(0xFFD6C7F3),
    activeBorder: Color(0xFF8C5FD3),
    numberColor: Color(0xFF6A3AB2),
  ),
  _MiniCardStyle(
    bg: Color(0xFFFFEDF3),
    border: Color(0xFFF3C3D4),
    activeBorder: Color(0xFFEC407A),
    numberColor: Color(0xFFD8316D),
  ),
];

const Map<String, String> _numberWordsEn = {
  '1': 'One',
  '2': 'Two',
  '3': 'Three',
  '4': 'Four',
  '5': 'Five',
  '6': 'Six',
  '7': 'Seven',
  '8': 'Eight',
  '9': 'Nine',
  '10': 'Ten',
};

/// Screen 4: Lesson Screen redesigned after the approved Study Buddy mockup:
/// - Warm cream backdrop with soft sky/bush top wash & bottom flower meadow
/// - Header with circular back button, STUDY BUDDY brand & profile switcher
/// - Subject-colored Lesson Info banner with 3D icon, badge, bilingual title & progress
/// - Large white learning card with sitting pointing lion mascot & dynamic wooden easel
/// - Prominent audio bar (Play/Pause/Replay, progress slider, timer, mute)
/// - 5 pastel "Let's Learn More!" interactive infographic mini-cards
/// - Bottom Previous, golden Quiz Time, and chunky orange Next pill buttons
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
  static const Color _bgCream = Color(0xFFFDF5E2);
  static const Color _cocoa = Color(0xFF4E2A0E);
  static const Color _orange = Color(0xFFFF8C00);
  static const Color _orangeLip = Color(0xFFCC5C00);
  static const List<String> _displayFallback = ['NotoSansTelugu'];

  late int _currentIndex;
  int _selectedItemIndex = 0;

  // Lightweight simulated playback progress synced with TTS speech trigger
  Timer? _audioTimer;
  Duration _elapsed = Duration.zero;
  Duration _duration = const Duration(seconds: 5);
  bool _isPlaying = false;
  bool _audioCompleted = false;

  ProgressService get _ps => widget.progressService;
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
    _duration = _estimateDuration(_lessonSpeechText());
    TtsService.instance.addListener(_onTtsChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeAutoRead());
  }

  @override
  void dispose() {
    _cancelAudioTimer();
    TtsService.instance.removeListener(_onTtsChanged);
    TtsService.instance.stop();
    super.dispose();
  }

  TextStyle _fredoka({
    double size = 18,
    Color color = _cocoa,
    FontWeight weight = FontWeight.w700,
    double height = 1.12,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: 'Fredoka',
      fontFamilyFallback: _displayFallback,
      fontSize: size,
      fontWeight: weight,
      fontVariations: [FontVariation('wght', weight.value.toDouble())],
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  TextStyle _nunito({
    double size = 13,
    Color color = _cocoa,
    FontWeight weight = FontWeight.w700,
    FontStyle style = FontStyle.normal,
    double height = 1.2,
  }) {
    return TextStyle(
      fontFamily: 'Nunito',
      fontFamilyFallback: _displayFallback,
      fontSize: size,
      fontWeight: weight,
      fontStyle: style,
      fontVariations: [FontVariation('wght', weight.value.toDouble())],
      color: color,
      height: height,
    );
  }

  String _lessonSpeechText() {
    return TtsService.instance.isTeluguSelected
        ? '${_topic.titleTe}. ${_topic.explanationTe}'
        : '${_topic.titleEn}. ${_topic.explanationEn}';
  }

  Duration _estimateDuration(String text) {
    final words = text.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
    final perWord = TtsService.instance.isSlow ? 0.62 : 0.42;
    final secs = (words * perWord).ceil().clamp(5, 25);
    return Duration(seconds: secs);
  }

  void _onTtsChanged() {
    if (!mounted) return;
    if (!TtsService.instance.isSpeaking && _isPlaying && _audioTimer == null) {
      setState(() => _isPlaying = false);
    }
  }

  void _cancelAudioTimer() {
    _audioTimer?.cancel();
    _audioTimer = null;
  }

  void _startProgressTicker() {
    _cancelAudioTimer();
    const tick = Duration(milliseconds: 100);
    _audioTimer = Timer.periodic(tick, (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      final next = _elapsed + tick;
      if (next >= _duration) {
        timer.cancel();
        _audioTimer = null;
        setState(() {
          _elapsed = _duration;
          _isPlaying = false;
          _audioCompleted = true;
        });
      } else {
        setState(() => _elapsed = next);
      }
    });
  }

  void _maybeAutoRead() {
    if (!mounted) return;
    if (!_ps.autoRead || !_ps.soundEnabled) return;
    _playLesson(fromStart: true);
  }

  Future<void> _playLesson({bool fromStart = false}) async {
    if (!_ps.soundEnabled) {
      await _ps.setSoundEnabled(true);
    }
    final text = _lessonSpeechText();
    final est = _estimateDuration(text);
    setState(() {
      _duration = est;
      if (fromStart || _audioCompleted) {
        _elapsed = Duration.zero;
        _audioCompleted = false;
      }
      _isPlaying = true;
    });
    _startProgressTicker();

    if (TtsService.instance.isTeluguSelected) {
      unawaited(TtsService.instance.speakLines(_explanationLines));
    } else {
      unawaited(TtsService.instance.speak(text));
    }
  }

  Future<void> _pauseLesson() async {
    _cancelAudioTimer();
    await TtsService.instance.stop();
    if (!mounted) return;
    setState(() {
      _isPlaying = false;
    });
  }

  Future<void> _togglePlayPauseReplay() async {
    SoundService.instance.playTap();
    if (_isPlaying) {
      await _pauseLesson();
    } else {
      await _playLesson(fromStart: _audioCompleted);
    }
  }

  Future<void> _replayLesson() async {
    SoundService.instance.playTap();
    await _playLesson(fromStart: true);
  }

  Future<void> _speakItem(VisualItem item, int index) async {
    SoundService.instance.playTap();
    setState(() {
      _selectedItemIndex = index;
      _audioCompleted = false;
      _elapsed = Duration.zero;
      _duration = const Duration(seconds: 3);
      _isPlaying = true;
    });
    _startProgressTicker();

    final enWord = _numberWordsEn[item.label.trim()];
    final speech = TtsService.instance.isTeluguSelected
        ? [item.label, item.subLabel].where((s) => s.trim().isNotEmpty).join(', ')
        : [item.label, enWord ?? item.subLabel]
            .where((s) => s.trim().isNotEmpty)
            .join(', ');
    unawaited(TtsService.instance.speak(speech));
  }

  Future<void> _goToIndex(int index) async {
    SoundService.instance.playTap();
    _cancelAudioTimer();
    await TtsService.instance.stop();
    if (!mounted) return;
    setState(() {
      _currentIndex = index;
      _selectedItemIndex = 0;
      _elapsed = Duration.zero;
      _audioCompleted = false;
      _isPlaying = false;
      _duration = _estimateDuration(_lessonSpeechText());
    });
    _maybeAutoRead();
  }

  Future<void> _openQuiz() async {
    SoundService.instance.playTap();
    _cancelAudioTimer();
    await TtsService.instance.stop();
    if (!mounted) return;
    setState(() => _isPlaying = false);

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TryYourselfScreen(
          progressService: _ps,
          topics: widget.topics,
          currentIndex: _currentIndex,
          onSelectTopicIndex: (nextIdx) {
            if (mounted && nextIdx >= 0 && nextIdx < widget.topics.length) {
              setState(() {
                _currentIndex = nextIdx;
                _selectedItemIndex = 0;
                _elapsed = Duration.zero;
                _audioCompleted = false;
                _isPlaying = false;
                _duration = _estimateDuration(_lessonSpeechText());
              });
            }
          },
        ),
      ),
    );
  }

  void _openProfileSwitcher() {
    SoundService.instance.playTap();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return ListenableBuilder(
          listenable: _ps,
          builder: (context, _) {
            final profiles = _ps.profiles;
            final activeId = _ps.activeProfileId;

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Who is learning today? 🦁',
                      textAlign: TextAlign.center,
                      style: _fredoka(size: 21),
                    ),
                    const SizedBox(height: 14),
                    ...profiles.map((p) {
                      final isActive = p.id == activeId;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Material(
                          color: isActive
                              ? AppColors.primary.withValues(alpha: 0.16)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () async {
                              SoundService.instance.playTap();
                              await _ps.switchProfile(p.id);
                              if (ctx.mounted) Navigator.of(ctx).pop();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isActive
                                      ? AppColors.primary
                                      : Colors.amber.shade200,
                                  width: isActive ? 2.5 : 1.5,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    p.avatarEmoji,
                                    style: const TextStyle(fontSize: 30),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          p.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: _fredoka(size: 17),
                                        ),
                                        Text(
                                          p.defaultClass,
                                          style: _nunito(
                                            size: 12.5,
                                            color: AppColors.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (isActive)
                                    const Icon(
                                      Icons.check_circle_rounded,
                                      color: AppColors.primary,
                                      size: 26,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _openVoiceNotesSheet() {
    SoundService.instance.playTap();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.background,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return ListenableBuilder(
          listenable: Listenable.merge([_ps, TtsService.instance]),
          builder: (context, _) {
            final lines = _explanationLines;
            final activeLine = TtsService.instance.activeLineIndex;
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '🦁 ${_topic.titleEn}',
                            style: _fredoka(size: 20),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          icon: const Icon(Icons.close_rounded, color: _cocoa),
                        ),
                      ],
                    ),
                    Text(
                      _topic.titleTe,
                      style: const TextStyle(
                        fontFamily: 'NotoSansTelugu',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFEDDDC4)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (int i = 0; i < lines.length; i++)
                            Container(
                              margin: const EdgeInsets.only(bottom: 6),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: activeLine == i
                                    ? AppColors.highlightYellow
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                lines[i],
                                style: const TextStyle(
                                  fontFamily: 'NotoSansTelugu',
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: _cocoa,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          const Divider(height: 16),
                          Text(
                            _topic.explanationEn,
                            style: _nunito(
                              size: 13.5,
                              color: AppColors.textMuted,
                              weight: FontWeight.w700,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    VoiceControls(
                      progressService: _ps,
                      showAutoRead: true,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _formatDuration(Duration d) {
    final total = d.inSeconds.clamp(0, 599);
    final mins = total ~/ 60;
    final secs = (total % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_ps, TtsService.instance]),
      builder: (context, _) {
        final topic = _topic;
        final palette = _SubjectPalette.forSubject(topic.subject);
        final profile = _ps.activeProfile;
        final items = topic.visualData.items;
        final safeIndex = items.isEmpty
            ? 0
            : _selectedItemIndex.clamp(0, items.length - 1);
        final activeItem = items.isEmpty ? null : items[safeIndex];
        final hasPrev = _currentIndex > 0;
        final hasNext = _currentIndex < widget.topics.length - 1;
        final progressValue =
            ((_currentIndex + 1) / widget.topics.length).clamp(0.0, 1.0);
        final audioProgress = _duration.inMilliseconds <= 0
            ? 0.0
            : (_elapsed.inMilliseconds / _duration.inMilliseconds)
                .clamp(0.0, 1.0);

        final media = MediaQuery.of(context);
        final isNarrow = media.size.width < 390;

        return Scaffold(
          backgroundColor: _bgCream,
          body: Stack(
            children: [
              // Top soft sky-blue + leafy corner background wash
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 210,
                child: IgnorePointer(
                  child: CustomPaint(painter: _TopSkyWashPainter()),
                ),
              ),

              // Bottom lush grassy daisies strip
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: IgnorePointer(
                  child: Image.asset(
                    'assets/images/lesson_bottom_grass.png',
                    fit: BoxFit.fitWidth,
                    alignment: Alignment.bottomCenter,
                  ),
                ),
              ),

              // Main scrollable foreground
              SafeArea(
                bottom: true,
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    isNarrow ? 12 : 14,
                    6,
                    isNarrow ? 12 : 14,
                    58,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ======================================================
                      // 1. HEADER (Back + STUDY BUDDY + Profile Switcher)
                      // ======================================================
                      _buildHeader(
                        profileName: profile.name,
                        isNarrow: isNarrow,
                      ),

                      const SizedBox(height: 12),

                      // ======================================================
                      // 2. LESSON INFO BANNER (Subject, Title, Telugu, 1/10)
                      // ======================================================
                      _buildLessonInfoBanner(
                        topic: topic,
                        palette: palette,
                        progressValue: progressValue,
                        isNarrow: isNarrow,
                      ),

                      const SizedBox(height: 12),

                      // ======================================================
                      // 3. LARGE ILLUSTRATED TEACHING CARD + AUDIO CONTROLS
                      // ======================================================
                      _buildMainLearningCard(
                        topic: topic,
                        palette: palette,
                        activeItem: activeItem,
                        audioProgress: audioProgress,
                        isNarrow: isNarrow,
                      ),

                      const SizedBox(height: 14),

                      // ======================================================
                      // 4. "Let's Learn More!" INFOGRAPHIC MINI-CARDS
                      // ======================================================
                      _buildMiniCardsHeader(isNarrow: isNarrow),
                      const SizedBox(height: 10),
                      _buildMiniCardsRow(
                        items: items,
                        selectedIndex: safeIndex,
                        isNarrow: isNarrow,
                      ),

                      const SizedBox(height: 16),

                      // ======================================================
                      // 5. BOTTOM NAV (Previous / Quiz Time / Next)
                      // ======================================================
                      _buildNavigationRow(
                        hasPrev: hasPrev,
                        hasNext: hasNext,
                        isNarrow: isNarrow,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader({
    required String profileName,
    required bool isNarrow,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Tooltip(
          message: 'Back',
          child: Material(
            color: Colors.white,
            shape: const CircleBorder(),
            elevation: 3,
            shadowColor: const Color(0x2E7A4B1E),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () {
                SoundService.instance.playTap();
                Navigator.of(context).maybePop();
              },
              child: const SizedBox(
                width: 42,
                height: 42,
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: _cocoa,
                  size: 24,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'STUDY\nBUDDY',
                maxLines: 2,
                style: _fredoka(
                  size: isNarrow ? 17.5 : 19.5,
                  color: _cocoa,
                  height: 0.9,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                'Learn with fun!',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _nunito(
                  size: isNarrow ? 10.5 : 11.5,
                  color: _cocoa,
                  weight: FontWeight.w800,
                  style: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isNarrow ? 136 : 164),
          child: Material(
            color: Colors.white.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(999),
            elevation: 3,
            shadowColor: const Color(0x267A4B1E),
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: _openProfileSwitcher,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(6, 5, 9, 5),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/images/header_cub_icon.png',
                        width: 24,
                        height: 24,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        profileName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _nunito(
                          size: isNarrow ? 11.8 : 13,
                          color: _cocoa,
                          weight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: _cocoa,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLessonInfoBanner({
    required Topic topic,
    required _SubjectPalette palette,
    required double progressValue,
    required bool isNarrow,
  }) {
    final iconWidget = palette.roundIcon
        ? ClipOval(
            child: Image.asset(
              palette.iconAsset,
              width: isNarrow ? 34 : 40,
              height: isNarrow ? 34 : 40,
              fit: BoxFit.cover,
            ),
          )
        : Image.asset(
            palette.iconAsset,
            width: isNarrow ? 36 : 42,
            height: isNarrow ? 36 : 42,
            fit: BoxFit.contain,
          );

    return GestureDetector(
      onTap: _openVoiceNotesSheet,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isNarrow ? 10 : 13,
          vertical: isNarrow ? 9 : 11,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: palette.bannerGradient,
          ),
          border: Border.all(color: palette.bannerBorder, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: Color(0x185C3A16),
              offset: Offset(0, 4),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            iconWidget,
            SizedBox(width: isNarrow ? 7 : 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: palette.badgeBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          topic.subject,
                          style: _nunito(
                            size: isNarrow ? 10.5 : 11.5,
                            color: palette.badgeText,
                            weight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          topic.titleEn,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: _fredoka(
                            size: isNarrow ? 14.5 : 16.5,
                            color: palette.titleColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    topic.titleTe,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'NotoSansTelugu',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: _cocoa,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 36,
              width: 1,
              margin: EdgeInsets.symmetric(horizontal: isNarrow ? 8 : 10),
              color: palette.bannerBorder,
            ),
            SizedBox(
              width: isNarrow ? 64 : 74,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${_currentIndex + 1} / ${widget.topics.length}',
                    maxLines: 1,
                    style: _fredoka(
                      size: isNarrow ? 13.5 : 15,
                      color: palette.titleColor,
                    ),
                  ),
                  Text(
                    'Lesson',
                    maxLines: 1,
                    style: _nunito(
                      size: isNarrow ? 10 : 10.8,
                      color: palette.titleColor,
                      weight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: 6.5,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: palette.trackColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    alignment: Alignment.centerLeft,
                    clipBehavior: Clip.antiAlias,
                    child: FractionallySizedBox(
                      widthFactor: progressValue,
                      heightFactor: 1.0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: palette.accent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainLearningCard({
    required Topic topic,
    required _SubjectPalette palette,
    required VisualItem? activeItem,
    required double audioProgress,
    required bool isNarrow,
  }) {
    final playIcon = _isPlaying
        ? Icons.pause_rounded
        : (_audioCompleted ? Icons.replay_rounded : Icons.play_arrow_rounded);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFFEDE0CE), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1C5C3A16),
            offset: Offset(0, 6),
            blurRadius: 16,
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Inner sky + meadow + sitting pointing lion cub + blank wooden easel
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 1236 / 655,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cw = constraints.maxWidth;
                  final ch = constraints.maxHeight;

                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/lesson_stage_bg.jpg',
                        fit: BoxFit.cover,
                      ),

                      // Top-left "Listen and Learn" speaker + bilingual prompt
                      Positioned(
                        left: cw * 0.032,
                        top: ch * 0.045,
                        right: cw * 0.42,
                        child: GestureDetector(
                          onTap: _replayLesson,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: isNarrow ? 36 : 42,
                                height: isNarrow ? 36 : 42,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFFFFEEB8),
                                      Color(0xFFFFD166),
                                    ],
                                  ),
                                  border: Border.all(
                                    color: palette.accent.withValues(alpha: 0.7),
                                    width: 2,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x285C3A16),
                                      offset: Offset(0, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.volume_up_rounded,
                                  color: palette.accentLip,
                                  size: isNarrow ? 21 : 24,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Listen and Learn',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: _fredoka(
                                        size: isNarrow ? 14 : 16.5,
                                        color: _cocoa,
                                      ),
                                    ),
                                    Text(
                                      'విని మరియు నేర్చుకోండి',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: 'NotoSansTelugu',
                                        fontSize: isNarrow ? 10 : 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: _cocoa,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Subtle voice settings chip (TE/EN & notes) at far top-right
                      Positioned(
                        top: ch * 0.045,
                        right: cw * 0.03,
                        child: GestureDetector(
                          onTap: _openVoiceNotesSheet,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  TtsService.instance.isTeluguSelected
                                      ? 'TE'
                                      : 'EN',
                                  style: _nunito(
                                    size: 10.5,
                                    color: palette.accentLip,
                                    weight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(width: 2),
                                Icon(
                                  Icons.tune_rounded,
                                  size: 13,
                                  color: palette.accentLip,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Interactive wooden easel board content (live per selected item!)
                      if (activeItem != null)
                        Positioned(
                          left: cw * 0.56,
                          top: ch * 0.30,
                          width: cw * 0.35,
                          height: ch * 0.57,
                          child: GestureDetector(
                            onTap: () => _speakItem(
                              activeItem,
                              topic.visualData.items.indexOf(activeItem),
                            ),
                            behavior: HitTestBehavior.opaque,
                            child: Center(
                              child: _EaselBoardContent(
                                topic: topic,
                                item: activeItem,
                                index: _selectedItemIndex,
                                isNarrow: isNarrow,
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 11),

          // Prominent Audio Playback Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: [
                // Play / Pause / Replay circle
                GestureDetector(
                  onTap: _togglePlayPauseReplay,
                  child: Container(
                    width: isNarrow ? 42 : 46,
                    height: isNarrow ? 42 : 46,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color.lerp(palette.accent, Colors.white, 0.25)!,
                          palette.accent,
                        ],
                      ),
                      border: Border.all(
                        color: const Color(0xFFFFE5B8),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: palette.accent.withValues(alpha: 0.35),
                          offset: const Offset(0, 3),
                          blurRadius: 7,
                        ),
                      ],
                    ),
                    child: Icon(
                      playIcon,
                      color: Colors.white,
                      size: isNarrow ? 26 : 29,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Audio progress slider
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 7,
                      activeTrackColor: palette.accent,
                      inactiveTrackColor: const Color(0xFFEEE3D1),
                      thumbColor: palette.accent,
                      overlayShape: SliderComponentShape.noOverlay,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 7.5,
                      ),
                      trackShape: const RoundedRectSliderTrackShape(),
                    ),
                    child: Slider(
                      value: audioProgress,
                      onChanged: (v) {
                        setState(() {
                          _elapsed = Duration(
                            milliseconds:
                                (v * _duration.inMilliseconds).round(),
                          );
                          _audioCompleted = v >= 0.99;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Time readout (0:00 / 0:05)
                Text(
                  '${_formatDuration(_elapsed)} / ${_formatDuration(_duration)}',
                  style: _nunito(
                    size: isNarrow ? 10.8 : 11.8,
                    color: _cocoa,
                    weight: FontWeight.w800,
                  ),
                ),

                const SizedBox(width: 7),

                // Sound mute toggle circle
                Material(
                  color: const Color(0xFFFBF3E4),
                  shape: CircleBorder(
                    side: BorderSide(
                      color: const Color(0xFFE7D8C2),
                      width: 1.5,
                    ),
                  ),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      SoundService.instance.playTap();
                      _ps.setSoundEnabled(!_ps.soundEnabled);
                    },
                    child: SizedBox(
                      width: isNarrow ? 34 : 38,
                      height: isNarrow ? 34 : 38,
                      child: Icon(
                        _ps.soundEnabled
                            ? Icons.volume_up_rounded
                            : Icons.volume_off_rounded,
                        color: _ps.soundEnabled
                            ? _cocoa
                            : AppColors.textMuted,
                        size: isNarrow ? 18 : 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniCardsHeader({required bool isNarrow}) {
    return Row(
      children: [
        const Icon(
          Icons.star_rounded,
          color: Color(0xFFFFC400),
          size: 26,
          shadows: [
            Shadow(
              color: Color(0x66B87500),
              offset: Offset(0, 1.5),
              blurRadius: 1,
            ),
          ],
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            "Let's Learn More!",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _fredoka(size: isNarrow ? 16 : 18, color: _cocoa),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            'ఇంకా నేర్చుకుందాం!',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'NotoSansTelugu',
              fontSize: isNarrow ? 11.5 : 13,
              fontWeight: FontWeight.w700,
              color: _cocoa,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMiniCardsRow({
    required List<VisualItem> items,
    required int selectedIndex,
    required bool isNarrow,
  }) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    final cardHeight = isNarrow ? 94.0 : 104.0;

    // Show 5 crisp cards side-by-side (even row when <= 5, horizontal scroll when > 5)
    if (items.length <= 5) {
      return Row(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 7),
            Expanded(
              child: SizedBox(
                height: cardHeight,
                child: _MiniInfographicCard(
                  item: items[i],
                  style: _miniCardPalette[i % _miniCardPalette.length],
                  selected: i == selectedIndex,
                  isNarrow: isNarrow,
                  titleStyle: _fredoka(
                    size: isNarrow ? 18 : 21,
                    color: _miniCardPalette[i % _miniCardPalette.length]
                        .numberColor,
                  ),
                  onTap: () => _speakItem(items[i], i),
                ),
              ),
            ),
          ],
        ],
      );
    }

    // For >5 items (e.g. Numbers 1–10, A–Z), size each card so 5 sit neatly across width!
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 7.0;
        final cardWidth = (constraints.maxWidth - gap * 4) / 5;
        return SizedBox(
          height: cardHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: gap),
            itemBuilder: (context, i) {
              final style = _miniCardPalette[i % _miniCardPalette.length];
              return SizedBox(
                width: cardWidth,
                child: _MiniInfographicCard(
                  item: items[i],
                  style: style,
                  selected: i == selectedIndex,
                  isNarrow: isNarrow,
                  titleStyle: _fredoka(
                    size: isNarrow ? 18 : 21,
                    color: style.numberColor,
                  ),
                  onTap: () => _speakItem(items[i], i),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildNavigationRow({
    required bool hasPrev,
    required bool hasNext,
    required bool isNarrow,
  }) {
    return Row(
      children: [
        // Previous white pill
        Expanded(
          flex: 29,
          child: Opacity(
            opacity: hasPrev ? 1.0 : 0.5,
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(999),
              elevation: hasPrev ? 2 : 0,
              shadowColor: const Color(0x225C3A16),
              child: InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: hasPrev ? () => _goToIndex(_currentIndex - 1) : null,
                child: Container(
                  height: isNarrow ? 44 : 48,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: const Color(0xFFE5D8C5),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.arrow_back_rounded,
                        size: isNarrow ? 16 : 18,
                        color: _cocoa,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          'Previous',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: _fredoka(
                            size: isNarrow ? 12.2 : 14,
                            color: _cocoa,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        // Center golden Quiz Time pill
        Expanded(
          flex: 38,
          child: GestureDetector(
            onTap: _openQuiz,
            child: Container(
              height: isNarrow ? 46 : 50,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFFF4C7),
                    Color(0xFFFFDF80),
                  ],
                ),
                border: Border.all(
                  color: const Color(0xFFF0C65B),
                  width: 1.6,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0xFFD9A72B),
                    offset: Offset(0, 3),
                    blurRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x227A4B1E),
                    offset: Offset(0, 6),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/explore_trophy.png',
                    width: isNarrow ? 21 : 24,
                    height: isNarrow ? 21 : 24,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Text(
                      'Quiz Time',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _fredoka(
                        size: isNarrow ? 13.5 : 15.5,
                        color: _cocoa,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        // Next orange pill
        Expanded(
          flex: 30,
          child: Opacity(
            opacity: hasNext ? 1.0 : 0.55,
            child: GestureDetector(
              onTap: hasNext ? () => _goToIndex(_currentIndex + 1) : null,
              child: Container(
                height: isNarrow ? 46 : 50,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFFFA51A),
                      _orange,
                    ],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: _orangeLip,
                      offset: Offset(0, 3),
                      blurRadius: 0,
                    ),
                    BoxShadow(
                      color: Color(0x38E06D00),
                      offset: Offset(0, 6),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        'Next',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _fredoka(
                          size: isNarrow ? 13.5 : 15.5,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: isNarrow ? 16 : 19,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// DYNAMIC WOODEN EASEL BOARD CONTENT (Shown next to the pointing lion cub!)
// =============================================================================

class _EaselBoardContent extends StatelessWidget {
  final Topic topic;
  final VisualItem item;
  final int index;
  final bool isNarrow;

  const _EaselBoardContent({
    required this.topic,
    required this.item,
    required this.index,
    required this.isNarrow,
  });

  @override
  Widget build(BuildContext context) {
    final style = _miniCardPalette[index % _miniCardPalette.length];
    final labelTrim = item.label.trim();
    final isNumber = RegExp(r'^\d{1,2}$').hasMatch(labelTrim);
    final isShortLetter = labelTrim.length <= 2 && !isNumber;

    // Numeric lessons (e.g. Numbers 1–10) show huge red/blue/green digit + word matching the reference!
    if (isNumber) {
      final word = _numberWordsEn[labelTrim] ?? item.subLabel;
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                labelTrim,
                style: TextStyle(
                  fontFamily: 'Fredoka',
                  fontSize: isNarrow ? 58 : 68,
                  fontWeight: FontWeight.w700,
                  fontVariations: const [FontVariation('wght', 700)],
                  color: style.numberColor,
                  height: 0.95,
                  shadows: const [
                    Shadow(
                      color: Color(0x405A220E),
                      offset: Offset(0, 3),
                      blurRadius: 2,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (word.isNotEmpty)
            Text(
              word,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontFamilyFallback: const ['NotoSansTelugu'],
                fontSize: isNarrow ? 18 : 22,
                fontWeight: FontWeight.w700,
                fontVariations: const [FontVariation('wght', 700)],
                color: const Color(0xFF4E2A0E),
                height: 1.05,
              ),
            ),
        ],
      );
    }

    // Alphabet / short syllable lessons show large glyph + word/subLabel
    if (isShortLetter && item.emoji.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              labelTrim,
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontFamilyFallback: const ['NotoSansTelugu'],
                fontSize: isNarrow ? 52 : 60,
                fontWeight: FontWeight.w700,
                fontVariations: const [FontVariation('wght', 700)],
                color: style.numberColor,
                height: 1.0,
              ),
            ),
          ),
          if (item.subLabel.isNotEmpty)
            Text(
              item.subLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Fredoka',
                fontFamilyFallback: ['NotoSansTelugu'],
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4E2A0E),
              ),
            ),
        ],
      );
    }

    // All other topics (Fruits, Animals, Shapes, English words, Telugu, Hindi)
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (item.emoji.isNotEmpty)
          Text(
            item.emoji,
            style: TextStyle(fontSize: isNarrow ? 34 : 42, height: 1.0),
          ),
        const SizedBox(height: 3),
        Flexible(
          child: Text(
            labelTrim,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Fredoka',
              fontFamilyFallback: const ['NotoSansTelugu'],
              fontSize: isNarrow ? 18 : 22,
              fontWeight: FontWeight.w700,
              fontVariations: const [FontVariation('wght', 700)],
              color: style.numberColor,
              height: 1.05,
            ),
          ),
        ),
        if (item.subLabel.isNotEmpty)
          Text(
            item.subLabel,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Nunito',
              fontFamilyFallback: const ['NotoSansTelugu'],
              fontSize: isNarrow ? 11.5 : 13,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF4E2A0E),
            ),
          ),
      ],
    );
  }
}

// =============================================================================
// MINI INFOGRAPHIC CARD ("Let's Learn More!" 1–5 row)
// =============================================================================

class _MiniInfographicCard extends StatelessWidget {
  final VisualItem item;
  final _MiniCardStyle style;
  final bool selected;
  final bool isNarrow;
  final TextStyle titleStyle;
  final VoidCallback onTap;

  const _MiniInfographicCard({
    required this.item,
    required this.style,
    required this.selected,
    required this.isNarrow,
    required this.titleStyle,
    required this.onTap,
  });

  Widget _buildVisualGraphic() {
    final trimmed = item.label.trim();
    // Playful counting emoji clusters for 1–5 matching the approved reference!
    switch (trimmed) {
      case '1':
        return Text('🍎', style: TextStyle(fontSize: isNarrow ? 26 : 30));
      case '2':
        return Text(
          '🍎🍎',
          style: TextStyle(fontSize: isNarrow ? 18 : 21, letterSpacing: -1),
        );
      case '3':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🍊', style: TextStyle(fontSize: isNarrow ? 14 : 16, height: 0.95)),
            Text('🍊🍊', style: TextStyle(fontSize: isNarrow ? 14 : 16, height: 0.95)),
          ],
        );
      case '4':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('⭐⭐', style: TextStyle(fontSize: isNarrow ? 13 : 15, height: 1.0)),
            Text('⭐⭐', style: TextStyle(fontSize: isNarrow ? 13 : 15, height: 1.0)),
          ],
        );
      case '5':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🌸🌸', style: TextStyle(fontSize: isNarrow ? 12 : 14, height: 1.0)),
            Text('🌸🌸🌸', style: TextStyle(fontSize: isNarrow ? 11.5 : 13, height: 1.0)),
          ],
        );
    }

    if (item.emoji.isNotEmpty) {
      return Text(
        item.emoji,
        textAlign: TextAlign.center,
        maxLines: 1,
        style: TextStyle(fontSize: isNarrow ? 24 : 28),
      );
    }

    return Text(
      item.subLabel,
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontFamily: 'NotoSansTelugu',
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        color: Color(0xFF4E2A0E),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: style.bg,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          decoration: BoxDecoration(
            color: style.bg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? style.activeBorder : style.border,
              width: selected ? 2.2 : 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: selected
                    ? style.activeBorder.withValues(alpha: 0.28)
                    : const Color(0x105C3A16),
                offset: Offset(0, selected ? 4 : 2),
                blurRadius: selected ? 8 : 4,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  item.label,
                  maxLines: 1,
                  style: titleStyle,
                ),
              ),
              Expanded(
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _buildVisualGraphic(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// SOFT TOP SKY & CORNER BUSHES BACKDROP PAINTER
// =============================================================================

class _TopSkyWashPainter extends CustomPainter {
  const _TopSkyWashPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // Soft sky-blue wash fading seamlessly into warm cream #FDF5E2
    final skyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFD6EFFF),
          Color(0xFFEAF7FA),
          Color(0x00FDF5E2),
        ],
        stops: [0.0, 0.56, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), skyPaint);

    // Subtle fluffy clouds
    final cloudPaint = Paint()..color = Colors.white.withValues(alpha: 0.72);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.44, 52),
        width: 110,
        height: 28,
      ),
      cloudPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.48, 42),
        width: 58,
        height: 28,
      ),
      cloudPaint,
    );

    // Tiny green leafy hill corners peeking cleanly behind the lesson info bar
    final bushDark = Paint()..color = const Color(0xFF8CD04C).withValues(alpha: 0.55);
    final bushLight = Paint()..color = const Color(0xFF9EE058).withValues(alpha: 0.45);
    canvas.drawCircle(Offset(14, size.height * 0.65), 42, bushDark);
    canvas.drawCircle(Offset(54, size.height * 0.73), 34, bushLight);
    canvas.drawCircle(Offset(size.width - 12, size.height * 0.63), 46, bushDark);
    canvas.drawCircle(Offset(size.width - 52, size.height * 0.72), 34, bushLight);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
