import 'package:chinnari_chaduvu/data/quiz_bank.dart';
import 'package:chinnari_chaduvu/data/stickers.dart';
import 'package:chinnari_chaduvu/data/topics.dart';
import 'package:chinnari_chaduvu/main.dart';
import 'package:chinnari_chaduvu/models/topic.dart';
import 'package:chinnari_chaduvu/screens/ask_ai_screen.dart';
import 'package:chinnari_chaduvu/screens/home_screen.dart';
import 'package:chinnari_chaduvu/screens/lesson_screen.dart';
import 'package:chinnari_chaduvu/screens/parent_screen.dart';
import 'package:chinnari_chaduvu/screens/subjects_screen.dart';
import 'package:chinnari_chaduvu/screens/try_yourself_screen.dart';
import 'package:chinnari_chaduvu/services/ask_ai_service.dart';
import 'package:chinnari_chaduvu/services/progress_service.dart';
import 'package:chinnari_chaduvu/services/tts_service.dart';
import 'package:chinnari_chaduvu/widgets/parent_gate_dialog.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void _mockTtsChannel() {
  const ttsChannel = MethodChannel('flutter_tts');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(ttsChannel, (call) async {
    switch (call.method) {
      case 'isLanguageAvailable':
        return 1;
      case 'setLanguage':
      case 'setSpeechRate':
      case 'setPitch':
      case 'setVolume':
      case 'awaitSpeakCompletion':
      case 'speak':
      case 'stop':
        return 1;
      default:
        return null;
    }
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    _mockTtsChannel();
  });

  group('Topic & Quiz Bank data integrity', () {
    test('has 42 unique topics (26 original + 16 v1.2 topics)', () {
      expect(allTopics.length, 42);
      final ids = allTopics.map((t) => t.id).toSet();
      expect(ids.length, allTopics.length);
    });

    test('every topic and quiz bank question has valid options and answer', () {
      for (final topic in allTopics) {
        expect(topic.options.length, greaterThanOrEqualTo(2), reason: topic.id);
        final optionIds = topic.options.map((o) => o.id).toSet();
        expect(
          optionIds.contains(topic.correctAnswer),
          isTrue,
          reason: 'Topic ${topic.id} correctAnswer missing from options',
        );
        final lineCount = topic.explanationTe
            .split('\n')
            .where((l) => l.trim().isNotEmpty)
            .length;
        expect(lineCount, inInclusiveRange(2, 3), reason: topic.id);

        final extras = extraQuestionsByTopicId[topic.id] ?? const [];
        for (final q in extras) {
          expect(q.options.length, greaterThanOrEqualTo(2), reason: topic.id);
          expect(
            q.options.any((o) => o.id == q.correctAnswer),
            isTrue,
            reason: 'Extra quiz question in ${topic.id} invalid correctAnswer',
          );
        }
      }
    });

    test('buildMiniQuizFor returns 3 questions for bank-backed topics', () {
      final mathTopic =
          allTopics.firstWhere((t) => t.id == 'c1_math_numbers_1_10');
      final quiz = buildMiniQuizFor(mathTopic);
      expect(quiz.length, 3);
    });

    test('every subject has topics for both UKG and Class 1', () {
      for (final level in ClassLevels.selectable) {
        for (final subject in appSubjects) {
          final list = topicsFor(classLevel: level, subject: subject.name);
          expect(
            list,
            isNotEmpty,
            reason: 'Missing topics for $level - ${subject.name}',
          );
        }
      }
    });
  });

  group('Stickers catalog', () {
    test('unlocks stickers as stars grow', () {
      expect(unlockedStickersFor(0), isEmpty);
      expect(unlockedStickersFor(1).first.id, 'cub_welcome');
      expect(unlockedStickersFor(5).length, 2);
      expect(nextStickerFor(1)?.requiredStars, 5);
    });
  });

  group('AskAiService (v1.3)', () {
    final service = AskAiService();

    test('solves +, -, and × arithmetic in Telugu', () {
      expect(service.answerQuestion('2 + 3').titleTe, contains('5'));
      expect(service.answerQuestion('5 - 2').titleTe, contains('3'));
      expect(service.answerQuestion('3 x 4').titleTe, contains('12'));
    });

    test('answers multiplication tables of 1–5', () {
      final t2 = service.answerQuestion('Table of 2');
      expect(t2.titleTe, contains('2'));
      expect(t2.visualData.items.length, 10);
      expect(t2.visualData.items.last.subLabel, '= 20');
    });

    test('answers before, after, and between questions', () {
      expect(service.answerQuestion('what comes after 12').titleTe, contains('13'));
      expect(service.answerQuestion('before 7').titleTe, contains('6'));
      expect(service.answerQuestion('between 5 and 7').titleTe, contains('6'));
    });

    test('answers bigger / smaller comparisons', () {
      expect(service.answerQuestion('which is bigger 7 or 4').titleTe, contains('7'));
      expect(service.answerQuestion('smaller 3 or 9').titleTe, contains('3'));
    });

    test('answers spelling queries with letter tiles', () {
      final ans = service.answerQuestion('spell mango');
      expect(ans.titleTe, contains('MANGO'));
      expect(ans.visualData.items.length, 5);
      expect(ans.visualData.items.first.emoji, 'M');
    });

    test('matches English, Telugu, and v1.2 topic keywords', () {
      expect(
        service.answerQuestion('tell me about fruits').matchedTopic?.id,
        'evs_fruits',
      );
      expect(
        service.answerQuestion('ఆకారాలు').matchedTopic?.id,
        'c1_math_shapes',
      );
      expect(
        service.answerQuestion('transport').matchedTopic?.id,
        'evs_transport',
      );
    });

    test('answerQuestionAsync uses offline fallback when proxy disabled', () async {
      final ans = await service.answerQuestionAsync(
        'Table of 3',
        onlineEnabled: false,
        proxyUrl: '',
      );
      expect(ans.fromOnlineProxy, isFalse);
      expect(ans.titleTe, contains('3'));
    });
  });

  group('ProgressService, Multi-Child Profiles & Parent Insights (v1.3)', () {
    test('migrates legacy v1.0–v1.2 single-profile data automatically',
        () async {
      SharedPreferences.setMockInitialValues({
        'cc_selected_class': 'UKG',
        'cc_completed_topic_ids': ['evs_fruits', 'evs_animals'],
        'cc_total_stars': 2,
        'cc_current_streak': 1,
        'cc_best_streak': 3,
      });

      final progress = ProgressService();
      await progress.init();
      expect(progress.profiles.length, 1);
      expect(progress.activeProfile.name, 'Little Buddy');
      expect(progress.totalStars, 2);
      expect(progress.selectedClass, 'UKG');
      expect(progress.isCompleted('evs_fruits'), isTrue);
      expect(progress.bestStreak, 3);
    });

    test('keeps sibling profiles, stars, streaks, and weak topics isolated',
        () async {
      final progress = ProgressService();
      await progress.init();
      final firstId = progress.activeProfileId;

      await progress.markTopicCompleted('evs_fruits');
      await progress.recordWrongAttempt('c1_math_shapes');
      await progress.recordWrongAttempt('c1_math_shapes');
      await progress.addRecentQuestion('Table of 2');
      expect(progress.totalStars, 1);
      expect(progress.weakTopics().first.id, 'c1_math_shapes');
      expect(progress.recentQuestions, ['Table of 2']);

      // Add second child profile
      final second = await progress.addProfile(
        name: 'Ananya',
        avatarEmoji: '🦋',
        defaultClass: 'UKG',
      );
      expect(progress.profiles.length, 2);
      expect(progress.activeProfileId, second.id);
      expect(progress.totalStars, 0);
      expect(progress.weakTopics(), isEmpty);
      expect(progress.recentQuestions, isEmpty);

      // Cannot delete last remaining profile after removing one
      expect(await progress.deleteProfile(second.id), isTrue);
      expect(progress.activeProfileId, firstId);
      expect(progress.totalStars, 1);
      expect(await progress.deleteProfile(firstId), isFalse);
    });

    test('generates weekly summary metrics and exportable text report',
        () async {
      final progress = ProgressService();
      await progress.init();
      final now = DateTime.now();

      await progress.markTopicCompleted('c1_math_addition', now: now);
      await progress.recordWrongAttempt('c1_math_subtraction');

      expect(progress.quizzesThisWeek(now: now), 1);
      expect(progress.activeDaysThisWeek(now: now), 1);
      expect(progress.last7DaysActivity(now: now).length, 7);

      final report = progress.buildParentSummaryReport(now: now);
      expect(report, contains('Study Buddy — Weekly Progress Summary'));
      expect(report, contains('Little Buddy'));
      expect(report, contains('Subtraction'));
    });

    test('persists optional online AI proxy config and audio settings',
        () async {
      final progress = ProgressService();
      await progress.init();

      await progress.setAutoRead(true);
      await progress.setVoiceLanguage(TtsService.langEnglish);
      await progress.setSpeechSlow(true);
      await progress.setOnlineAiConfig(
        enabled: true,
        proxyUrl: 'https://example.com/ask',
      );

      expect(progress.autoRead, isTrue);
      expect(progress.voiceLanguage, TtsService.langEnglish);
      expect(progress.speechSlow, isTrue);
      expect(progress.onlineAiEnabled, isTrue);
      expect(progress.onlineAiProxyUrl, 'https://example.com/ask');

      // Restore defaults
      await progress.setAutoRead(false);
      await progress.setVoiceLanguage(TtsService.langTelugu);
      await progress.setSpeechSlow(false);
      await progress.setOnlineAiConfig(enabled: false, proxyUrl: '');
    });
  });

  testWidgets('Splash screen shows Study Buddy and Learn with fun',
      (tester) async {
    final progress = ProgressService();
    await progress.init();

    await tester.pumpWidget(ChinnariChaduvuApp(progressService: progress));
    expect(find.text('Study Buddy'), findsOneWidget);
    expect(find.text('Learn with fun ✨'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();
    expect(find.text('Little Buddy!'), findsOneWidget);
    expect(find.text('UKG'), findsOneWidget);
    expect(find.text('Class 1'), findsOneWidget);
  });

  testWidgets('Ask AI screen answers table query and saves Recent Questions',
      (tester) async {
    final progress = ProgressService();
    await progress.init();

    await tester.pumpWidget(
      MaterialApp(
        home: AskAiScreen(progressService: progress),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('🛡️ Offline Kid-Safe Mode'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Table of 2');
    await tester.tap(find.text('అడుగు'));
    await tester.pumpAndSettle();

    expect(find.text('2 వ ఎక్కం (Table of 2) 🎯'), findsOneWidget);
    expect(find.text('🕒 Recent Questions'), findsOneWidget);
    expect(progress.recentQuestions, contains('Table of 2'));
  });

  testWidgets('Parent screen shows profiles, weekly summary & online AI card',
      (tester) async {
    final progress = ProgressService();
    await progress.init();
    await progress.recordWrongAttempt('c1_math_shapes');

    await tester.pumpWidget(
      MaterialApp(
        home: ParentScreen(progressService: progress),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Child Profiles'), findsOneWidget);
    expect(find.text('Add Child'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Weekly Summary'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Weekly Summary'), findsOneWidget);
    expect(find.text('Export'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Practice Next (Needs Revision)'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Shapes'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Optional Online AI Mode'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Optional Online AI Mode'), findsOneWidget);
  });

  testWidgets('Full mini-quiz records wrong attempts, star & sticker',
      (tester) async {
    final progress = ProgressService();
    await progress.init();
    final topic = allTopics.firstWhere((t) => t.id == 'c1_math_numbers_1_10');

    await tester.pumpWidget(
      MaterialApp(
        home: TryYourselfScreen(
          progressService: progress,
          topics: [topic],
          currentIndex: 0,
          questionsOverride: const [
            QuizQuestion(
              question: 'Q1: Pick A',
              options: [
                PracticeOption(id: 'a', emoji: '🍎', label: 'Opt A'),
                PracticeOption(id: 'b', emoji: '🍌', label: 'Opt B'),
              ],
              correctAnswer: 'a',
            ),
            QuizQuestion(
              question: 'Q2: Pick B',
              options: [
                PracticeOption(id: 'a', emoji: '🍎', label: 'Opt A'),
                PracticeOption(id: 'b', emoji: '🍌', label: 'Opt B'),
              ],
              correctAnswer: 'b',
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Wrong answer -> Malli try chey + wrong attempt recorded
    await tester.tap(find.text('Opt B'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.textContaining('Malli try chey!'), findsOneWidget);
    expect(progress.wrongAttemptsByTopic[topic.id], 1);

    await tester.tap(find.text('Opt A'));
    await tester.pumpAndSettle();
    final nextBtn = find.text('Next Question (2/2)');
    await tester.ensureVisible(nextBtn);
    await tester.tap(nextBtn);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Opt B'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('Roar! Shabash!'), findsOneWidget);
    expect(progress.totalStars, 1);
    expect(progress.currentStreak, 1);
  });

  testWidgets('Home opens ParentGateDialog before Parent Screen',
      (tester) async {
    final progress = ProgressService();
    await progress.init();

    await tester.pumpWidget(
      ChinnariChaduvuApp(
        progressService: progress,
        homeOverride: HomeScreen(progressService: progress),
      ),
    );
    await tester.pumpAndSettle();

    final parentBtn = find.text('Parent Insights');
    await tester.ensureVisible(parentBtn);
    await tester.tap(parentBtn);
    await tester.pumpAndSettle();
    expect(find.byType(ParentGateDialog), findsOneWidget);
  });

  testWidgets(
      'Modern dashboard renders cleanly on small phone and bottom nav works',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final progress = ProgressService();
    await progress.init();
    await progress.markTopicCompleted('evs_fruits');

    await tester.pumpWidget(
      ChinnariChaduvuApp(
        progressService: progress,
        homeOverride: HomeScreen(progressService: progress),
      ),
    );
    await tester.pumpAndSettle();

    // Header, greeting, Learning Journey card, Overall pill, stars & streak
    expect(find.text('STUDY\nBUDDY'), findsOneWidget);
    expect(find.text('Learn with fun!'), findsOneWidget);
    expect(find.text('Hello,'), findsOneWidget);
    expect(find.text('Little Buddy!'), findsOneWidget);
    expect(find.text('Your Learning Journey'), findsOneWidget);
    expect(find.text('Overall'), findsOneWidget);
    expect(find.text('1 Day Streak'), findsOneWidget);
    expect(find.text('1 Topics Completed\nof 42'), findsOneWidget);
    expect(find.text('Choose Your Class'), findsOneWidget);
    expect(find.text('Explore More'), findsOneWidget);
    expect(find.text('Little steps,\nbig discoveries!'), findsOneWidget);

    // Overall dropdown cycles to UKG -> Class 1 -> Overall
    await tester.tap(find.text('Overall'));
    await tester.pumpAndSettle();
    expect(find.text('UKG'), findsWidgets);

    // Bottom navigation: Learn opens Subjects
    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a Subject'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Bottom navigation: Rewards opens Stickers
    await tester.tap(find.text('Rewards'));
    await tester.pumpAndSettle();
    expect(find.text('My Sticker Album'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Bottom navigation: Parents triggers Parent Gate
    await tester.tap(find.text('Parents'));
    await tester.pumpAndSettle();
    expect(find.byType(ParentGateDialog), findsOneWidget);
  });

  testWidgets(
      'Illustrated SubjectsScreen renders cleanly on 360x640 and navigates',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final progress = ProgressService();
    await progress.init();
    await progress.markTopicCompleted('evs_fruits');

    await tester.pumpWidget(
      ChinnariChaduvuApp(
        progressService: progress,
        homeOverride: SubjectsScreen(
          progressService: progress,
          classLevel: ClassLevels.class1,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('STUDY\nBUDDY'), findsOneWidget);
    expect(find.text('Learn with fun!'), findsOneWidget);
    expect(find.text('Little Buddy'), findsOneWidget);
    expect(find.text('Choose a Subject'), findsOneWidget);
    expect(find.text('Explore, Learn and Grow!'), findsOneWidget);
    expect(find.text('Maths'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Telugu'), findsOneWidget);
    expect(find.text('అక్షరాలు మరియు\nపదాలు'), findsOneWidget);
    expect(find.text('Hindi'), findsOneWidget);
    expect(find.text('अक्षर और\nशब्द'), findsOneWidget);
    expect(find.text('EVS'), findsOneWidget);
    expect(find.text('You are doing great!'), findsOneWidget);
    expect(find.text('Keep learning, Little Buddy!'), findsOneWidget);

    // Tapping wooden signboard opens class picker and switches to UKG
    await tester.tap(find.text('Choose a Subject'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('🧸 UKG'));
    await tester.pumpAndSettle();
    expect(progress.selectedClass, ClassLevels.ukg);

    // Tapping Maths opens TopicListScreen
    await tester.tap(find.text('Maths'));
    await tester.pumpAndSettle();
    expect(find.text('🔢 Maths'), findsOneWidget);
  });

  testWidgets(
      'Illustrated LessonScreen renders cleanly on 360x640 and updates easel',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final progress = ProgressService();
    await progress.init();
    final mathTopics =
        topicsFor(classLevel: ClassLevels.class1, subject: 'Maths');

    await tester.pumpWidget(
      ChinnariChaduvuApp(
        progressService: progress,
        homeOverride: LessonScreen(
          progressService: progress,
          topics: mathTopics,
          initialIndex: 0,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('STUDY\nBUDDY'), findsOneWidget);
    expect(find.text('Maths'), findsOneWidget);
    expect(find.text('Numbers 1–10'), findsOneWidget);
    expect(find.text('1 / ${mathTopics.length}'), findsOneWidget);
    expect(find.text('Listen and Learn'), findsOneWidget);
    expect(find.text('విని మరియు నేర్చుకోండి'), findsOneWidget);
    expect(find.text('One'), findsOneWidget);
    expect(find.text("Let's Learn More!"), findsOneWidget);
    expect(find.text('Previous'), findsOneWidget);
    expect(find.text('Quiz Time'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    // Tapping mini card "2" updates the wooden easel to "Two"
    await tester.tap(find.text('2'));
    await tester.pump();
    expect(find.text('Two'), findsOneWidget);

    // Tapping Next advances to lesson 2
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('2 / ${mathTopics.length}'), findsOneWidget);

    // Tapping Quiz Time opens TryYourselfScreen
    await tester.tap(find.text('Quiz Time'));
    await tester.pumpAndSettle();
    expect(find.byType(TryYourselfScreen), findsOneWidget);
  });
}
