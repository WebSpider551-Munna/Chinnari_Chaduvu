import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../data/topics.dart';
import '../models/topic.dart';
import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../theme/app_theme.dart';
import 'stickers_screen.dart';
import 'topic_list_screen.dart';

/// Screen 2: Subjects — Study Buddy illustrated pastel card layout.
/// Matches the approved Study Buddy reference design:
/// - Sky & meadow hero with back button, STUDY BUDDY brand, profile switcher,
///   wooden "Choose a Subject" signboard with green leaves, and pointing lion cub
/// - 2x2 illustrated subject cards (Maths, English, Telugu, Hindi) + full-width EVS
/// - Real live completion progress bars & tactile "Continue →" pill buttons
/// - Motivational lavender rewards banner with 3D trophy & shooting golden stars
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
  static const Color _bgCream = Color(0xFFFDF5E2);
  static const Color _cocoa = Color(0xFF4E2A0E);
  static const Color _englishBlue = Color(0xFF154FA3);
  static const Color _hindiPlum = Color(0xFF5B2334);
  static const Color _evsGreen = Color(0xFF1B4D2E);

  static const List<String> _displayFallback = ['NotoSansTelugu'];

  late String _activeClass;

  ProgressService get _ps => widget.progressService;

  @override
  void initState() {
    super.initState();
    _activeClass = widget.classLevel;
  }

  TextStyle _fredoka({
    double size = 20,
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
    double height = 1.22,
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

  SubjectInfo _subjectInfo(String name) {
    return appSubjects.firstWhere((s) => s.name == name);
  }

  double _subjectProgress(String subjectName) {
    final list = topicsFor(classLevel: _activeClass, subject: subjectName);
    if (list.isEmpty) return 0;
    final done = list.where((t) => _ps.isCompleted(t.id)).length;
    return (done / list.length).clamp(0.0, 1.0);
  }

  void _openSubject(String subjectName) {
    SoundService.instance.playTap();
    final subject = _subjectInfo(subjectName);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TopicListScreen(
          progressService: _ps,
          classLevel: _activeClass,
          subject: subject,
        ),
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

  Future<void> _switchClass(String newClass) async {
    SoundService.instance.playTap();
    setState(() => _activeClass = newClass);
    await _ps.setSelectedClass(newClass);
  }

  void _openClassPicker() {
    SoundService.instance.playTap();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Choose Class',
                  textAlign: TextAlign.center,
                  style: _fredoka(size: 22),
                ),
                const SizedBox(height: 14),
                Row(
                  children: ClassLevels.selectable.map((level) {
                    final selected = _activeClass == level;
                    final color = level == ClassLevels.ukg
                        ? AppColors.ukg
                        : AppColors.class1;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: level == ClassLevels.ukg ? 6 : 0,
                          left: level == ClassLevels.class1 ? 6 : 0,
                        ),
                        child: Material(
                          color: selected ? color : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () async {
                              await _switchClass(level);
                              if (ctx.mounted) Navigator.of(ctx).pop();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: selected
                                      ? color
                                      : const Color(0xFFE7DAC6),
                                  width: 2,
                                ),
                              ),
                              child: Text(
                                level == ClassLevels.ukg
                                    ? '🧸 UKG'
                                    : '🚀 Class 1',
                                textAlign: TextAlign.center,
                                style: _fredoka(
                                  size: 18,
                                  color: selected ? Colors.white : _cocoa,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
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

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _ps,
      builder: (context, _) {
        final profile = _ps.activeProfile;
        final mathsProgress = _subjectProgress('Maths');
        final englishProgress = _subjectProgress('English');
        final teluguProgress = _subjectProgress('Telugu');
        final hindiProgress = _subjectProgress('Hindi');
        final evsProgress = _subjectProgress('EVS');

        final media = MediaQuery.of(context);
        final isNarrow = media.size.width < 390;

        return Scaffold(
          backgroundColor: _bgCream,
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ==========================================================
                // 1. HERO HEADER (Sky, meadow, pointing cub, wooden sign)
                // ==========================================================
                _buildHero(
                  topPadding: media.padding.top,
                  profileName: profile.name,
                  isNarrow: isNarrow,
                ),

                // ==========================================================
                // 2. SUBJECT CARDS GRID (Maths/English, Telugu/Hindi, EVS)
                // ==========================================================
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Row 1: Maths | English
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: _SubjectGridCard(
                                title: 'Maths',
                                subtitle: 'Numbers and\nCounting',
                                imageAsset:
                                    'assets/images/subject_maths_icon.png',
                                progress: mathsProgress,
                                gradientColors: const [
                                  Color(0xFFFFF1DF),
                                  Color(0xFFFFDBB2),
                                ],
                                borderColor: const Color(0xFFF0C699),
                                titleColor: _cocoa,
                                trackColor: const Color(0xFFF4DEC4),
                                accentColor: const Color(0xFFFF8800),
                                accentLipColor: const Color(0xFFD96900),
                                isNarrow: isNarrow,
                                titleStyle: _fredoka(
                                  size: isNarrow ? 20 : 23,
                                  color: _cocoa,
                                ),
                                subtitleStyle: _nunito(
                                  size: isNarrow ? 11.2 : 12.2,
                                  color: _cocoa,
                                  height: 1.18,
                                ),
                                percentStyle: _nunito(
                                  size: isNarrow ? 11.2 : 12.2,
                                  color: _cocoa,
                                  weight: FontWeight.w800,
                                ),
                                buttonStyle: _fredoka(
                                  size: isNarrow ? 13 : 14.5,
                                  color: Colors.white,
                                ),
                                onTap: () => _openSubject('Maths'),
                              ),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: _SubjectGridCard(
                                title: 'English',
                                subtitle: 'Letters and\nWords',
                                imageAsset:
                                    'assets/images/subject_english_icon.png',
                                progress: englishProgress,
                                gradientColors: const [
                                  Color(0xFFE9F6FF),
                                  Color(0xFFC1E2FF),
                                ],
                                borderColor: const Color(0xFFA7D3F8),
                                titleColor: _englishBlue,
                                trackColor: const Color(0xFFD2E7F9),
                                accentColor: const Color(0xFF1976D2),
                                accentLipColor: const Color(0xFF0E55A0),
                                isNarrow: isNarrow,
                                titleStyle: _fredoka(
                                  size: isNarrow ? 20 : 23,
                                  color: _englishBlue,
                                ),
                                subtitleStyle: _nunito(
                                  size: isNarrow ? 11.2 : 12.2,
                                  color: _englishBlue,
                                  height: 1.18,
                                ),
                                percentStyle: _nunito(
                                  size: isNarrow ? 11.2 : 12.2,
                                  color: _englishBlue,
                                  weight: FontWeight.w800,
                                ),
                                buttonStyle: _fredoka(
                                  size: isNarrow ? 13 : 14.5,
                                  color: Colors.white,
                                ),
                                onTap: () => _openSubject('English'),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Row 2: Telugu | Hindi
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: _SubjectGridCard(
                                title: 'Telugu',
                                subtitle: 'అక్షరాలు మరియు\nపదాలు',
                                imageAsset:
                                    'assets/images/subject_telugu_icon.png',
                                progress: teluguProgress,
                                gradientColors: const [
                                  Color(0xFFFFF8D9),
                                  Color(0xFFFFE79B),
                                ],
                                borderColor: const Color(0xFFEED381),
                                titleColor: _cocoa,
                                trackColor: const Color(0xFFF3DFA2),
                                accentColor: const Color(0xFFF5A60A),
                                accentLipColor: const Color(0xFFCF7E00),
                                isNarrow: isNarrow,
                                titleStyle: _fredoka(
                                  size: isNarrow ? 20 : 23,
                                  color: _cocoa,
                                ),
                                subtitleStyle: const TextStyle(
                                  fontFamily: 'NotoSansTelugu',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: _cocoa,
                                  height: 1.25,
                                ),
                                percentStyle: _nunito(
                                  size: isNarrow ? 11.2 : 12.2,
                                  color: _cocoa,
                                  weight: FontWeight.w800,
                                ),
                                buttonStyle: _fredoka(
                                  size: isNarrow ? 13 : 14.5,
                                  color: Colors.white,
                                ),
                                onTap: () => _openSubject('Telugu'),
                              ),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: _SubjectGridCard(
                                title: 'Hindi',
                                subtitle: 'अक्षर और\nशब्द',
                                imageAsset:
                                    'assets/images/subject_hindi_icon.png',
                                progress: hindiProgress,
                                gradientColors: const [
                                  Color(0xFFFFF0F4),
                                  Color(0xFFFFCEE0),
                                ],
                                borderColor: const Color(0xFFF1B3C9),
                                titleColor: _hindiPlum,
                                trackColor: const Color(0xFFF4D1DF),
                                accentColor: const Color(0xFFEC3B72),
                                accentLipColor: const Color(0xFFBF2153),
                                isNarrow: isNarrow,
                                titleStyle: _fredoka(
                                  size: isNarrow ? 20 : 23,
                                  color: _hindiPlum,
                                ),
                                subtitleStyle: _nunito(
                                  size: isNarrow ? 12 : 13,
                                  color: _hindiPlum,
                                  weight: FontWeight.w700,
                                  height: 1.2,
                                ),
                                percentStyle: _nunito(
                                  size: isNarrow ? 11.2 : 12.2,
                                  color: _hindiPlum,
                                  weight: FontWeight.w800,
                                ),
                                buttonStyle: _fredoka(
                                  size: isNarrow ? 13 : 14.5,
                                  color: Colors.white,
                                ),
                                onTap: () => _openSubject('Hindi'),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Row 3: EVS (full-width illustrated nature banner card)
                      _EvsWideCard(
                        progress: evsProgress,
                        isNarrow: isNarrow,
                        titleStyle: _fredoka(
                          size: isNarrow ? 22 : 25,
                          color: _evsGreen,
                        ),
                        subtitleStyle: _nunito(
                          size: isNarrow ? 12 : 13,
                          color: _evsGreen,
                          height: 1.2,
                        ),
                        percentStyle: _nunito(
                          size: isNarrow ? 11.8 : 12.8,
                          color: _evsGreen,
                          weight: FontWeight.w800,
                        ),
                        buttonStyle: _fredoka(
                          size: isNarrow ? 13.5 : 15,
                          color: Colors.white,
                        ),
                        onTap: () => _openSubject('EVS'),
                      ),

                      const SizedBox(height: 14),

                      // ======================================================
                      // 3. MOTIVATIONAL REWARDS BANNER
                      // ======================================================
                      _RewardsBanner(
                        profileName: profile.name,
                        isNarrow: isNarrow,
                        titleStyle: _fredoka(
                          size: isNarrow ? 18 : 21,
                          color: _cocoa,
                        ),
                        subtitleStyle: _nunito(
                          size: isNarrow ? 12.5 : 14,
                          color: _cocoa,
                          weight: FontWeight.w700,
                          style: FontStyle.italic,
                        ),
                        onTap: _openStickers,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHero({
    required double topPadding,
    required String profileName,
    required bool isNarrow,
  }) {
    final heroHeight = (isNarrow ? 196.0 : 214.0) + topPadding;

    return SizedBox(
      height: heroHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Meadow + sky + pointing lion cub backdrop
          ClipPath(
            clipper: const _HeroBottomCurveClipper(),
            child: Image.asset(
              'assets/images/subjects_hero_bg.jpg',
              fit: BoxFit.cover,
              alignment: Alignment.bottomRight,
            ),
          ),

          // Subtle top-left warm cream wash for crisp logo legibility
          IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFFDF5E2).withValues(alpha: 0.72),
                    const Color(0xFFFDF5E2).withValues(alpha: 0.14),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.42, 0.72],
                ),
              ),
            ),
          ),

          // Top header bar (back button + brand + profile pill)
          Positioned(
            top: topPadding + 8,
            left: 14,
            right: 14,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Circular white back button
                Tooltip(
                  message: 'Back',
                  child: Material(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    elevation: 3,
                    shadowColor: const Color(0x337A4B1E),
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
                // Brand text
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
                // Profile switcher pill
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isNarrow ? 136 : 164),
                  child: Material(
                    color: Colors.white.withValues(alpha: 0.96),
                    borderRadius: BorderRadius.circular(999),
                    elevation: 3,
                    shadowColor: const Color(0x2E7A4B1E),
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
            ),
          ),

          // Wooden signboard on lower-left facing the pointing lion cub
          Positioned(
            left: 12,
            bottom: 20,
            child: GestureDetector(
              onTap: _openClassPicker,
              child: _WoodenSignboard(
                width: isNarrow ? 210 : 238,
                titleStyle: _fredoka(
                  size: isNarrow ? 21 : 24,
                  color: _cocoa,
                  height: 1.05,
                ),
                subtitleStyle: _nunito(
                  size: isNarrow ? 11.2 : 12.6,
                  color: _cocoa,
                  weight: FontWeight.w800,
                  height: 1.15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// HERO BOTTOM CURVE CLIPPER
// =============================================================================

class _HeroBottomCurveClipper extends CustomClipper<Path> {
  const _HeroBottomCurveClipper();

  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height - 14)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height + 6,
        size.width,
        size.height - 14,
      )
      ..lineTo(size.width, 0)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// =============================================================================
// WOODEN SIGNBOARD ("Choose a Subject / Explore, Learn and Grow!")
// =============================================================================

class _WoodenSignboard extends StatelessWidget {
  final double width;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;

  const _WoodenSignboard({
    required this.width,
    required this.titleStyle,
    required this.subtitleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.025,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Tiny green leaf sprigs behind the corners
          const Positioned(
            top: -10,
            left: 16,
            child: _LeafSprig(angle: -0.6),
          ),
          const Positioned(
            bottom: -9,
            left: 22,
            child: _LeafSprig(angle: 2.3),
          ),
          const Positioned(
            bottom: -8,
            right: 20,
            child: _LeafSprig(angle: 0.9),
          ),
          // Main wooden plank
          Container(
            width: width,
            padding: const EdgeInsets.fromLTRB(14, 13, 14, 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFCDCA4),
                  Color(0xFFF2BE74),
                  Color(0xFFDFA04D),
                ],
              ),
              border: Border.all(
                color: const Color(0xFFC58234),
                width: 2,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0xFF9E5F1B),
                  offset: Offset(0, 4),
                  blurRadius: 0,
                ),
                BoxShadow(
                  color: Color(0x384E2A0E),
                  offset: Offset(0, 8),
                  blurRadius: 12,
                ),
              ],
            ),
            child: CustomPaint(
              painter: const _WoodGrainPainter(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Choose a Subject',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: titleStyle,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Explore, Learn and Grow!',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: subtitleStyle,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LeafSprig extends StatelessWidget {
  final double angle;

  const _LeafSprig({required this.angle});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: CustomPaint(
        size: const Size(22, 16),
        painter: _LeafPainter(),
      ),
    );
  }
}

class _LeafPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()..color = const Color(0xFF68B637);
    final p2 = Paint()..color = const Color(0xFF8CD04C);
    final path1 = Path()
      ..moveTo(size.width * 0.2, size.height * 0.85)
      ..quadraticBezierTo(0, size.height * 0.1, size.width * 0.65, 0)
      ..quadraticBezierTo(
          size.width * 0.72, size.height * 0.68, size.width * 0.2, size.height * 0.85);
    final path2 = Path()
      ..moveTo(size.width * 0.42, size.height * 0.9)
      ..quadraticBezierTo(
          size.width * 0.9, size.height * 0.9, size.width, size.height * 0.25)
      ..quadraticBezierTo(
          size.width * 0.52, size.height * 0.3, size.width * 0.42, size.height * 0.9);
    canvas.drawPath(path1, p1);
    canvas.drawPath(path2, p2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WoodGrainPainter extends CustomPainter {
  const _WoodGrainPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x22995A18)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    for (final yFrac in [0.22, 0.56, 0.82]) {
      final y = size.height * yFrac;
      final path = Path()
        ..moveTo(0, y)
        ..cubicTo(
          size.width * 0.32,
          y - 2.5,
          size.width * 0.68,
          y + 2.5,
          size.width,
          y - 1,
        );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// =============================================================================
// 2x2 SUBJECT GRID CARD (Maths, English, Telugu, Hindi)
// =============================================================================

class _SubjectGridCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageAsset;
  final double progress;
  final List<Color> gradientColors;
  final Color borderColor;
  final Color titleColor;
  final Color trackColor;
  final Color accentColor;
  final Color accentLipColor;
  final bool isNarrow;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;
  final TextStyle percentStyle;
  final TextStyle buttonStyle;
  final VoidCallback onTap;

  const _SubjectGridCard({
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    required this.progress,
    required this.gradientColors,
    required this.borderColor,
    required this.titleColor,
    required this.trackColor,
    required this.accentColor,
    required this.accentLipColor,
    required this.isNarrow,
    required this.titleStyle,
    required this.subtitleStyle,
    required this.percentStyle,
    required this.buttonStyle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (progress * 100).round();

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.fromLTRB(
            isNarrow ? 10 : 12,
            12,
            isNarrow ? 9 : 11,
            12,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            border: Border.all(color: borderColor, width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Color(0x185C3A16),
                offset: Offset(0, 5),
                blurRadius: 12,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top area: left text + progress, right 3D illustration
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 52,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: titleStyle,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: subtitleStyle,
                        ),
                        const SizedBox(height: 10),
                        _ProgressBar(
                          progress: progress,
                          trackColor: trackColor,
                          fillColor: accentColor,
                          height: 8.5,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '$pct% Complete',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: percentStyle,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    flex: 48,
                    child: SizedBox(
                      height: isNarrow ? 88 : 98,
                      child: Image.asset(
                        imageAsset,
                        fit: BoxFit.contain,
                        alignment: Alignment.centerRight,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 11),
              // Full-width pill "Continue →" button
              _ContinuePillButton(
                label: 'Continue',
                color: accentColor,
                lipColor: accentLipColor,
                textStyle: buttonStyle,
                height: isNarrow ? 36 : 40,
                onTap: onTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// FULL-WIDTH EVS CARD
// =============================================================================

class _EvsWideCard extends StatelessWidget {
  final double progress;
  final bool isNarrow;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;
  final TextStyle percentStyle;
  final TextStyle buttonStyle;
  final VoidCallback onTap;

  const _EvsWideCard({
    required this.progress,
    required this.isNarrow,
    required this.titleStyle,
    required this.subtitleStyle,
    required this.percentStyle,
    required this.buttonStyle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (progress * 100).round();
    final cardHeight = isNarrow ? 138.0 : 148.0;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          height: cardHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFE7FAEC),
                Color(0xFFC5F0D2),
              ],
            ),
            border: Border.all(
              color: const Color(0xFFABDFBC),
              width: 1.5,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x181B4D2E),
                offset: Offset(0, 5),
                blurRadius: 12,
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Right-anchored 3D Earth, trees, bunny, and deer on meadow grass
              Positioned(
                top: 0,
                bottom: 0,
                right: 0,
                child: Image.asset(
                  'assets/images/subject_evs_bg.png',
                  fit: BoxFit.fitHeight,
                  alignment: Alignment.bottomRight,
                ),
              ),

              // Left info column
              Positioned(
                left: 16,
                top: 14,
                bottom: 14,
                width: isNarrow ? 138 : 156,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'EVS',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: titleStyle,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Nature and\nOur Surroundings',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: subtitleStyle,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ProgressBar(
                          progress: progress,
                          trackColor: const Color(0xFFC2E7CE),
                          fillColor: const Color(0xFF169E4B),
                          height: 8.5,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '$pct% Complete',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: percentStyle,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Emerald green "Continue →" pill positioned over right grass
              Positioned(
                right: 12,
                bottom: 12,
                child: SizedBox(
                  width: isNarrow ? 114 : 128,
                  child: _ContinuePillButton(
                    label: 'Continue',
                    color: const Color(0xFF169E4B),
                    lipColor: const Color(0xFF0E7636),
                    textStyle: buttonStyle,
                    height: isNarrow ? 36 : 39,
                    onTap: onTap,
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
// REUSABLE PROGRESS BAR & TACTILE PILL BUTTON
// =============================================================================

class _ProgressBar extends StatelessWidget {
  final double progress;
  final Color trackColor;
  final Color fillColor;
  final double height;

  const _ProgressBar({
    required this.progress,
    required this.trackColor,
    required this.fillColor,
    this.height = 8.5,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: fillColor.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      alignment: Alignment.centerLeft,
      clipBehavior: Clip.antiAlias,
      child: clamped <= 0
          ? const SizedBox.shrink()
          : FractionallySizedBox(
              widthFactor: clamped,
              heightFactor: 1.0,
              child: Container(
                decoration: BoxDecoration(
                  color: fillColor,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
    );
  }
}

class _ContinuePillButton extends StatelessWidget {
  final String label;
  final Color color;
  final Color lipColor;
  final TextStyle textStyle;
  final double height;
  final VoidCallback onTap;

  const _ContinuePillButton({
    required this.label,
    required this.color,
    required this.lipColor,
    required this.textStyle,
    required this.height,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: lipColor,
              offset: const Offset(0, 3),
              blurRadius: 0,
            ),
            BoxShadow(
              color: color.withValues(alpha: 0.30),
              offset: const Offset(0, 5),
              blurRadius: 8,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textStyle,
              ),
            ),
            const SizedBox(width: 5),
            const Icon(
              Icons.arrow_forward_rounded,
              color: Colors.white,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// BOTTOM MOTIVATIONAL REWARDS BANNER
// =============================================================================

class _RewardsBanner extends StatelessWidget {
  final String profileName;
  final bool isNarrow;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;
  final VoidCallback onTap;

  const _RewardsBanner({
    required this.profileName,
    required this.isNarrow,
    required this.titleStyle,
    required this.subtitleStyle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isNarrow ? 12 : 16,
            vertical: 11,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Color(0xFFF4ECFF),
                Color(0xFFE7DAFF),
              ],
            ),
            border: Border.all(
              color: const Color(0xFFD9C7F5),
              width: 1.5,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x145E3B8E),
                offset: Offset(0, 4),
                blurRadius: 10,
              ),
            ],
          ),
          child: Row(
            children: [
              // 3D Golden Trophy cup
              SizedBox(
                width: isNarrow ? 50 : 58,
                height: isNarrow ? 50 : 58,
                child: Image.asset(
                  'assets/images/explore_trophy.png',
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(width: isNarrow ? 10 : 12),
              // Motivational text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'You are doing great!',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: titleStyle,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      'Keep learning, $profileName!',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: subtitleStyle,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              // Trailing golden shooting stars curving up on the right
              CustomPaint(
                size: Size(isNarrow ? 64 : 84, 52),
                painter: const _ShootingStarsPainter(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShootingStarsPainter extends CustomPainter {
  const _ShootingStarsPainter();

  void _drawStar(Canvas canvas, Offset center, double outerR, Color fill, Color stroke) {
    final innerR = outerR * 0.48;
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final r = i.isEven ? outerR : innerR;
      final angle = -math.pi / 2 + i * math.pi / 5;
      final pt = Offset(
        center.dx + math.cos(angle) * r,
        center.dy + math.sin(angle) * r,
      );
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(
      path,
      Paint()
        ..color = stroke
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Soft curving golden shooting trail
    final trail = Path()
      ..moveTo(0, size.height * 0.94)
      ..quadraticBezierTo(
        size.width * 0.52,
        size.height * 0.88,
        size.width * 0.86,
        size.height * 0.38,
      );
    final trailPaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0x00FFD24C),
          Color(0xAAFFD04D),
          Color(0xFFFFB703),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 5.5;
    canvas.drawPath(trail, trailPaint);

    // Three ascending golden stars
    _drawStar(
      canvas,
      Offset(size.width * 0.24, size.height * 0.62),
      5.5,
      const Color(0xFFFFE15A),
      const Color(0xFFE09A00),
    );
    _drawStar(
      canvas,
      Offset(size.width * 0.48, size.height * 0.40),
      7.2,
      const Color(0xFFFFDD44),
      const Color(0xFFE09200),
    );
    _drawStar(
      canvas,
      Offset(size.width * 0.82, size.height * 0.34),
      13.5,
      const Color(0xFFFFD428),
      const Color(0xFFD98200),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
