import 'package:chinnari_chaduvu/data/quiz_bank.dart';
import 'package:chinnari_chaduvu/data/stickers.dart';
import 'package:chinnari_chaduvu/data/topics.dart';
import 'package:chinnari_chaduvu/main.dart';
import 'package:chinnari_chaduvu/models/topic.dart';
import 'package:chinnari_chaduvu/screens/home_screen.dart';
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

  group('Topic & Quiz Bank data integrity (v1.2)', () {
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

  group('AskAiService', () {
    final service = AskAiService();

    test('solves simple addition and subtraction in Telugu', () {
      final add = service.answerQuestion('2 + 3');
      expect(add.titleTe, contains('5'));
      expect(add.matchedTopic?.id, 'c1_math_addition');

      final sub = service.answerQuestion('5 - 2');
      expect(sub.titleTe, contains('3'));
      expect(sub.matchedTopic?.id, 'c1_math_subtraction');
    });

    test('matches English, Telugu, and new v1.2 topic keywords', () {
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
  });

  group('ProgressService, Streaks & Settings', () {
    test('persists stars, daily streak, auto-read, and resets cleanly',
        () async {
      final progress = ProgressService();
      await progress.init();
      expect(progress.totalStars, 0);
      expect(progress.currentStreak, 0);

      final first = await progress.markTopicCompleted('evs_fruits');
      expect(first, isTrue);
      expect(progress.totalStars, 1);
      expect(progress.currentStreak, 1);
      expect(progress.bestStreak, 1);

      final duplicate = await progress.markTopicCompleted('evs_fruits');
      expect(duplicate, isFalse);
      expect(progress.totalStars, 1);
      expect(progress.currentStreak, 1);

      // Consecutive next day grows streak
      await progress.recordDailyActivity(
        now: DateTime.now().add(const Duration(days: 1)),
      );
      expect(progress.currentStreak, 2);
      expect(progress.bestStreak, 2);

      await progress.setAutoRead(true);
      await progress.setVoiceLanguage(TtsService.langEnglish);
      await progress.setSpeechSlow(true);
      expect(progress.autoRead, isTrue);
      expect(progress.voiceLanguage, TtsService.langEnglish);
      expect(progress.speechSlow, isTrue);

      await progress.resetAllProgress();
      expect(progress.totalStars, 0);
      expect(progress.currentStreak, 0);
      expect(progress.completedTopicIds, isEmpty);

      // Restore defaults
      await progress.setAutoRead(false);
      await progress.setVoiceLanguage(TtsService.langTelugu);
      await progress.setSpeechSlow(false);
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
    expect(find.text('UKG'), findsOneWidget);
    expect(find.text('Class 1'), findsOneWidget);
    expect(find.text('My Stickers & Streak'), findsOneWidget);
  });

  testWidgets('Full 3-question mini-quiz flow awards star & sticker',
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

    expect(find.text('Mini-Quiz (1/2)'), findsOneWidget);
    // Wrong answer -> Malli try chey
    await tester.tap(find.text('Opt B'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.textContaining('Malli try chey!'), findsOneWidget);

    // Right answer on Q1 -> advance to Q2
    await tester.tap(find.text('Opt A'));
    await tester.pumpAndSettle();
    final nextBtn = find.text('Next Question (2/2)');
    await tester.ensureVisible(nextBtn);
    await tester.tap(nextBtn);
    await tester.pumpAndSettle();

    expect(find.text('Mini-Quiz (2/2)'), findsOneWidget);
    await tester.tap(find.text('Opt B'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('Roar! Shabash!'), findsOneWidget);
    expect(find.textContaining('Little Cub'), findsOneWidget);
    expect(progress.totalStars, 1);
    expect(progress.currentStreak, 1);
  });

  testWidgets('Stickers screen & Parent Gate open cleanly from Home',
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

    final stickersBtn = find.text('My Stickers & Streak');
    await tester.ensureVisible(stickersBtn);
    await tester.tap(stickersBtn);
    await tester.pumpAndSettle();
    expect(find.text('My Sticker Album'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    final parentBtn = find.text('Parent Screen');
    await tester.ensureVisible(parentBtn);
    await tester.tap(parentBtn);
    await tester.pumpAndSettle();
    expect(find.byType(ParentGateDialog), findsOneWidget);
  });

  testWidgets('Lesson screen renders tap-to-hear & Auto-Read control',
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

    await tester.tap(find.text('Class 1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Maths'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1. Numbers 1–10'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Tap any card to hear'), findsOneWidget);
    expect(find.text('🔁 Auto-Read'), findsOneWidget);
    expect(find.text('TE తెలుగు'), findsOneWidget);
  });
}
