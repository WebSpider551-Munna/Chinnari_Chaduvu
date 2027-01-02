import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/topics.dart';
import '../models/topic.dart';
import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../theme/app_theme.dart';
import '../widgets/parent_gate_dialog.dart';
import 'ask_ai_screen.dart';
import 'lesson_screen.dart';
import 'parent_screen.dart';
import 'stickers_screen.dart';
import 'subjects_screen.dart';

/// Home Screen designed directly after the approved Study Buddy reference art:
/// - Warm cream meadow hero with two 3D lion cubs (boy blue shirt/backpack,
///   girl pink bow/shirt/backpack) & floating golden stars
/// - Stacked header logo + orange speaker mute circle + golden star pill with '+'
/// - Floating "Your Learning Journey" card with circular ring, Overall dropdown,
///   streak/completed stats, and chunky 3D "Continue Learning →" button
/// - Illustrated side-by-side UKG (mint) & Class 1 (sky) cards
/// - 3-column pastel "Explore More" cards with 3D icons & circle arrow buttons
/// - "Little steps, big discoveries!" reading-cub & castle banner
/// - Rounded white bottom dock with active orange underline on Home
class HomeScreen extends StatefulWidget {
  final ProgressService progressService;

  const HomeScreen({
    super.key,
    required this.progressService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color _bgCream = Color(0xFFFDF5E2);
  static const Color _cocoa = Color(0xFF4E2A0E);
  static const Color _cocoaSoft = Color(0xFF6B4423);
  static const Color _orange = Color(0xFFFF8C00);
  static const Color _orangeDark = Color(0xFFE06D00);
  static const Color _orangeLip = Color(0xFFCC5C00);
  static const Color _mintCard = Color(0xFFD3EEDF);
  static const Color _skyCard = Color(0xFFCDE7FA);
  static const Color _lavenderCard = Color(0xFFEDE4FF);
  static const Color _peachCard = Color(0xFFFFEFD3);
  static const Color _mintExplore = Color(0xFFDDF4DF);
  static const Color _ukgGreen = Color(0xFF0A6B3E);
  static const Color _ukgBtn = Color(0xFF0B874E);
  static const Color _c1Blue = Color(0xFF154FA3);
  static const Color _c1Btn = Color(0xFF1976D2);

  static const List<String> _displayFallback = ['NotoSansTelugu'];

  /// Filter used by the "Overall ⌄" pill inside Your Learning Journey.
  String _progressScope = 'Overall';

  ProgressService get _ps => widget.progressService;

  TextStyle _fredoka({
    double size = 18,
    Color color = _cocoa,
    FontWeight weight = FontWeight.w700,
    double height = 1.15,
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
    double size = 14,
    Color color = _cocoa,
    FontWeight weight = FontWeight.w700,
    FontStyle style = FontStyle.normal,
    double height = 1.25,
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

  Future<void> _selectClass(String classLevel) async {
    SoundService.instance.playTap();
    await _ps.setSelectedClass(classLevel);
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SubjectsScreen(
          progressService: _ps,
          classLevel: classLevel,
        ),
      ),
    );
  }

  void _continueLearning() {
    SoundService.instance.playTap();
    final targetClass = _progressScope == 'Overall'
        ? _ps.selectedClass
        : _progressScope;
    final classTopics = allTopicsForClass(targetClass);
    final nextIncompleteIndex =
        classTopics.indexWhere((t) => !_ps.isCompleted(t.id));

    if (nextIncompleteIndex >= 0 && classTopics.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => LessonScreen(
            progressService: _ps,
            topics: classTopics,
            initialIndex: nextIncompleteIndex,
          ),
        ),
      );
      return;
    }

    _selectClass(targetClass);
  }

  Future<void> _openParentScreen() async {
    SoundService.instance.playTap();
    final allowed = await ParentGateDialog.show(context);
    if (!allowed || !mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ParentScreen(progressService: _ps),
      ),
    );
  }

  void _openStickers() {
    SoundService.instance.playTap();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => StickersScreen(progressService: _ps),
      ),
    );
  }

  void _openAskAi() {
    SoundService.instance.playTap();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AskAiScreen(progressService: _ps),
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
                                          style: _fredoka(size: 17),
                                        ),
                                        Text(
                                          p.defaultClass,
                                          style: _nunito(
                                            size: 13,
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
                    const SizedBox(height: 4),
                    Text(
                      'Parents can add profiles in Parent Insights 🔒',
                      textAlign: TextAlign.center,
                      style: _nunito(
                        size: 12,
                        color: AppColors.textMuted,
                        weight: FontWeight.w600,
                      ),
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

  void _cycleScope() {
    SoundService.instance.playTap();
    setState(() {
      if (_progressScope == 'Overall') {
        _progressScope = ClassLevels.ukg;
      } else if (_progressScope == ClassLevels.ukg) {
        _progressScope = ClassLevels.class1;
      } else {
        _progressScope = 'Overall';
      }
    });
  }

  void _handleBottomNav(int index) {
    switch (index) {
      case 0:
        break;
      case 1:
        _selectClass(_ps.selectedClass);
        break;
      case 2:
        _openStickers();
        break;
      case 3:
        _openParentScreen();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _ps,
      builder: (context, _) {
        final profile = _ps.activeProfile;
        final stars = _ps.totalStars;
        final streak = _ps.currentStreak;
        final soundOn = _ps.soundEnabled;

        final List<Topic> scopedTopics = _progressScope == 'Overall'
            ? allTopics
            : allTopicsForClass(_progressScope);
        final int totalTopics = scopedTopics.length;
        final int completedTopics =
            scopedTopics.where((t) => _ps.isCompleted(t.id)).length;
        final double progress = totalTopics == 0
            ? 0.0
            : (completedTopics / totalTopics).clamp(0.0, 1.0);

        return Scaffold(
          backgroundColor: _bgCream,
          body: Stack(
            children: [
              // Subtle warm cream vertical gradient canvas
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFDF5E2), Color(0xFFFFF8EC)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
              SafeArea(
                bottom: false,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 1. HEADER + HERO MEADOW BANNER (seamless overlap)
                      _buildHeroHeader(
                        profileName: profile.name,
                        stars: stars,
                        soundOn: soundOn,
                      ),

                      // 2. YOUR LEARNING JOURNEY FLOATING CARD (overlapping meadow bottom)
                      Transform.translate(
                        offset: const Offset(0, -18),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: _buildLearningJourneyCard(
                            progress: progress,
                            completed: completedTopics,
                            total: totalTopics,
                            streak: streak,
                          ),
                        ),
                      ),

                      // 3. CHOOSE YOUR CLASS
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    'Choose Your Class',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: _fredoka(
                                      size: 20,
                                      weight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () => _selectClass(_ps.selectedClass),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'See All',
                                        style: _nunito(
                                          size: 13,
                                          color: _orangeDark,
                                          weight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(width: 3),
                                      const Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 16,
                                        color: _orangeDark,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildIllustratedClassCard(
                                    title: 'UKG',
                                    subtitle: 'Fun First Lessons',
                                    telugu: 'చిట్టి సింహం\nసరదా పాఠాలు',
                                    imageAsset: 'assets/images/class_ukg_bg.jpg',
                                    bgColor: _mintCard,
                                    titleColor: _ukgGreen,
                                    buttonColor: _ukgBtn,
                                    onTap: () => _selectClass(ClassLevels.ukg),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: _buildIllustratedClassCard(
                                    title: 'Class 1',
                                    subtitle: 'Explore and Learn',
                                    telugu: 'మొదటి తరగతి\nపాఠాలు',
                                    imageAsset: 'assets/images/class_1_bg.jpg',
                                    bgColor: _skyCard,
                                    titleColor: _c1Blue,
                                    buttonColor: _c1Btn,
                                    onTap: () =>
                                        _selectClass(ClassLevels.class1),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),

                            // 4. EXPLORE MORE (3 equal-width pastel cards)
                            Text(
                              'Explore More',
                              style: _fredoka(
                                size: 20,
                                weight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildExploreCard(
                                    asset: 'assets/images/explore_wand.png',
                                    title: 'Ask your\nStudy Buddy',
                                    subtitle:
                                        'Ask questions in\nTelugu or English',
                                    bgColor: _lavenderCard,
                                    borderColor: const Color(0xFFDCD0FF),
                                    arrowColor: const Color(0xFF9346E8),
                                    onTap: _openAskAi,
                                  ),
                                ),
                                const SizedBox(width: 9),
                                Expanded(
                                  child: _buildExploreCard(
                                    asset: 'assets/images/explore_trophy.png',
                                    title: 'My Stickers &\nRewards',
                                    subtitle:
                                        'See your stars\nand jungle stickers',
                                    bgColor: _peachCard,
                                    borderColor: const Color(0xFFF6DEB6),
                                    arrowColor: const Color(0xFFF58A07),
                                    onTap: _openStickers,
                                  ),
                                ),
                                const SizedBox(width: 9),
                                Expanded(
                                  child: _buildExploreCard(
                                    asset: 'assets/images/explore_parent.png',
                                    title: 'Parent Insights',
                                    subtitle: 'Track progress\nand set goals',
                                    bgColor: _mintExplore,
                                    borderColor: const Color(0xFFC3E8C7),
                                    arrowColor: const Color(0xFF238636),
                                    onTap: _openParentScreen,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // 5. LITTLE STEPS, BIG DISCOVERIES BANNER
                            _buildDiscoveryBanner(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: _buildBottomDock(),
        );
      },
    );
  }

  // ===========================================================================
  // TOP HEADER + HERO ILLUSTRATION
  // ===========================================================================

  Widget _buildHeroHeader({
    required String profileName,
    required int stars,
    required bool soundOn,
  }) {
    return SizedBox(
      height: 248,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Meadow + two 3D lion cubs hero illustration anchored to bottom-right
          Positioned(
            top: 24,
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset(
              'assets/images/home_hero_banner.jpg',
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
            ),
          ),

          // Soft cream gradient fade over top & left so header/greeting read crisply
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _bgCream,
                    _bgCream.withValues(alpha: 0.92),
                    _bgCream.withValues(alpha: 0.0),
                  ],
                  stops: const [0.0, 0.34, 0.62],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 62,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _bgCream,
                    _bgCream.withValues(alpha: 0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // Header row + Greeting positioned cleanly over cream area
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Bar
                Row(
                  children: [
                    // Rounded golden lion cub badge + stacked STUDY BUDDY text
                    Image.asset(
                      'assets/images/header_cub_icon.png',
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'STUDY\nBUDDY',
                            style: _fredoka(
                              size: 16,
                              weight: FontWeight.w700,
                              height: 0.92,
                              color: _cocoa,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            'Learn with fun!',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _nunito(
                              size: 11,
                              weight: FontWeight.w700,
                              style: FontStyle.italic,
                              color: _cocoaSoft,
                              height: 1.05,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    // Circular white speaker / mute button
                    GestureDetector(
                      onTap: () async {
                        final next = !soundOn;
                        await _ps.setSoundEnabled(next);
                        if (next) SoundService.instance.playTap();
                      },
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(
                          soundOn
                              ? Icons.volume_up_rounded
                              : Icons.volume_off_rounded,
                          color: soundOn ? _orange : Colors.grey.shade500,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Golden Star Pill with orange '+' button
                    GestureDetector(
                      onTap: _openStickers,
                      child: Container(
                        height: 42,
                        padding: const EdgeInsets.fromLTRB(9, 4, 5, 4),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFFD84D), Color(0xFFF5B11A)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: const Color(0xFFE59808),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFD98E00)
                                  .withValues(alpha: 0.3),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Color(0xFFE88A00),
                              size: 23,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '$stars',
                              style: _fredoka(
                                size: 17,
                                color: _cocoa,
                                weight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              width: 28,
                              height: 28,
                              decoration: const BoxDecoration(
                                color: Color(0xFFFF8800),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Greeting (tap to switch child profile!)
                FractionallySizedBox(
                  widthFactor: 0.56,
                  child: GestureDetector(
                    onTap: _openProfileSwitcher,
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Hello,',
                          style: _fredoka(
                            size: 28,
                            weight: FontWeight.w700,
                            height: 1.02,
                            color: _cocoa,
                          ),
                        ),
                        Text(
                          '$profileName!',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: _fredoka(
                            size: 24,
                            weight: FontWeight.w700,
                            height: 1.05,
                            color: _cocoa,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Ready to learn\ntoday?',
                          style: _nunito(
                            size: 14,
                            weight: FontWeight.w700,
                            color: _cocoa,
                            height: 1.2,
                          ),
                        ),
                      ],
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

  // ===========================================================================
  // YOUR LEARNING JOURNEY FLOATING CARD
  // ===========================================================================

  Widget _buildLearningJourneyCard({
    required double progress,
    required int completed,
    required int total,
    required int streak,
  }) {
    final pct = (progress * 100).round();
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 13, 14, 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF3E4CE), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFC49450).withValues(alpha: 0.16),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top row: Title + "Overall ⌄" pill button
          Row(
            children: [
              Expanded(
                child: Text(
                  'Your Learning Journey',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _fredoka(size: 18, weight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _cycleScope,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFA826), Color(0xFFF57C00)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [
                      BoxShadow(
                        color: _orangeDark.withValues(alpha: 0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _progressScope,
                        style: _nunito(
                          size: 12,
                          color: Colors.white,
                          weight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Body row: Circular ring | Stats | Chunky Continue Learning button
          Row(
            children: [
              // Circular Progress Ring
              SizedBox(
                width: 82,
                height: 82,
                child: CustomPaint(
                  painter: _ProgressRingPainter(
                    progress: progress,
                    trackColor: const Color(0xFFF5EDE0),
                    fillStart: const Color(0xFFFFC107),
                    fillEnd: const Color(0xFFFF8800),
                    strokeWidth: 9.5,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$pct%',
                          style: _fredoka(
                            size: 21,
                            weight: FontWeight.w700,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          'Completed',
                          style: _nunito(
                            size: 9.5,
                            color: _cocoaSoft,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Thin vertical divider
              Container(
                width: 1,
                height: 58,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                color: const Color(0xFFEEE0CC),
              ),

              // Streak + Completed count column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFEFE0),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.local_fire_department_rounded,
                            color: Color(0xFFFF6D00),
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '$streak Day Streak',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _nunito(
                              size: 12,
                              color: _cocoa,
                              weight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 1),
                          child: Icon(
                            Icons.emoji_events_rounded,
                            color: Color(0xFFF5A623),
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '$completed Topics Completed\nof $total',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: _nunito(
                              size: 10.5,
                              color: _cocoaSoft,
                              weight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              // Chunky 3D orange "Continue Learning →" button + playful sparkles
              Stack(
                clipBehavior: Clip.none,
                children: [
                  GestureDetector(
                    onTap: _continueLearning,
                    child: Container(
                      width: 88,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFA51F), Color(0xFFF57C00)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                            color: _orangeLip,
                            offset: Offset(0, 4),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Continue',
                            maxLines: 1,
                            style: _nunito(
                              size: 12,
                              color: Colors.white,
                              weight: FontWeight.w800,
                              height: 1.15,
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Learning',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: _nunito(
                                    size: 11.5,
                                    color: Colors.white,
                                    weight: FontWeight.w800,
                                    height: 1.15,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Tiny playful spark ticks at top-right corner
                  Positioned(
                    top: -8,
                    right: -6,
                    child: CustomPaint(
                      size: const Size(16, 16),
                      painter: _SparkTicksPainter(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // ILLUSTRATED CLASS CARDS (UKG & Class 1)
  // ===========================================================================

  Widget _buildIllustratedClassCard({
    required String title,
    required String subtitle,
    required String telugu,
    required String imageAsset,
    required Color bgColor,
    required Color titleColor,
    required Color buttonColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 170,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.9),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: titleColor.withValues(alpha: 0.12),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                imageAsset,
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
              ),
              // Subtle left wash so text always pops crisply against artwork
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        bgColor.withValues(alpha: 0.94),
                        bgColor.withValues(alpha: 0.72),
                        bgColor.withValues(alpha: 0.0),
                      ],
                      stops: const [0.0, 0.44, 0.72],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 13, 8, 11),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _fredoka(
                        size: 23,
                        color: titleColor,
                        weight: FontWeight.w700,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(height: 3),
                    FractionallySizedBox(
                      widthFactor: 0.68,
                      child: Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: _nunito(
                          size: 11,
                          color: _cocoa,
                          weight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    FractionallySizedBox(
                      widthFactor: 0.64,
                      child: Text(
                        telugu,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: _nunito(
                          size: 11,
                          color: _cocoa,
                          weight: FontWeight.w700,
                          height: 1.25,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Pill button "Start Learning →"
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: buttonColor,
                        borderRadius: BorderRadius.circular(999),
                        boxShadow: [
                          BoxShadow(
                            color: buttonColor.withValues(alpha: 0.35),
                            offset: const Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              'Start Learning',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: _nunito(
                                size: 10.5,
                                color: Colors.white,
                                weight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 13,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // EXPLORE MORE 3-COLUMN CARDS
  // ===========================================================================

  Widget _buildExploreCard({
    required String asset,
    required String title,
    required String subtitle,
    required Color bgColor,
    required Color borderColor,
    required Color arrowColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 148,
          padding: const EdgeInsets.fromLTRB(7, 8, 7, 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderColor, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 46,
                    child: Center(
                      child: Image.asset(
                        asset,
                        width: 44,
                        height: 44,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: _fredoka(
                      size: 12.2,
                      color: _cocoa,
                      weight: FontWeight.w700,
                      height: 1.12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 18),
                      child: Text(
                        subtitle,
                        textAlign: TextAlign.center,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: _nunito(
                          size: 9.2,
                          color: _cocoaSoft,
                          weight: FontWeight.w700,
                          height: 1.18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: arrowColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // DISCOVERY BANNER ("Little steps, big discoveries!")
  // ===========================================================================

  Widget _buildDiscoveryBanner() {
    return Container(
      height: 68,
      decoration: BoxDecoration(
        color: const Color(0xFFFCECD5),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFC49450).withValues(alpha: 0.14),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/discover_banner.jpg',
            fit: BoxFit.cover,
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 86),
              child: Text(
                'Little steps,\nbig discoveries!',
                textAlign: TextAlign.center,
                maxLines: 2,
                style: _fredoka(
                  size: 15,
                  color: _cocoa,
                  weight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // CUSTOM ROUNDED BOTTOM DOCK
  // ===========================================================================

  Widget _buildBottomDock() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 14,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              _BottomNavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                selected: true,
                onTap: () => _handleBottomNav(0),
              ),
              _BottomNavItem(
                icon: Icons.menu_book_rounded,
                label: 'Learn',
                selected: false,
                onTap: () => _handleBottomNav(1),
              ),
              _BottomNavItem(
                icon: Icons.emoji_events_rounded,
                label: 'Rewards',
                selected: false,
                onTap: () => _handleBottomNav(2),
              ),
              _BottomNavItem(
                icon: Icons.lock_rounded,
                label: 'Parents',
                selected: false,
                onTap: () => _handleBottomNav(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFFFF8800) : const Color(0xFF5D4636);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 4),
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 11.5,
                fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
                fontVariations: [
                  FontVariation('wght', selected ? 800 : 700),
                ],
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFFF8800) : Colors.transparent,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color fillStart;
  final Color fillEnd;
  final double strokeWidth;

  const _ProgressRingPainter({
    required this.progress,
    required this.trackColor,
    required this.fillStart,
    required this.fillEnd,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0) return;

    final rect = Rect.fromCircle(center: center, radius: radius);
    final sweepPaint = Paint()
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: 1.5 * math.pi,
        colors: [fillStart, fillEnd, fillStart],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * progress.clamp(0.0, 1.0),
      false,
      sweepPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor;
  }
}

class _SparkTicksPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF8800)
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(2, 6), const Offset(5, 1), paint);
    canvas.drawLine(const Offset(7, 9), const Offset(13, 5), paint);
    canvas.drawLine(const Offset(9, 14), const Offset(15, 13), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
