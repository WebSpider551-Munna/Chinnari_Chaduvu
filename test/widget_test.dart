import 'package:chinnari_chaduvu/data/topics.dart';
import 'package:chinnari_chaduvu/main.dart';
import 'package:chinnari_chaduvu/models/topic.dart';
import 'package:chinnari_chaduvu/services/ask_ai_service.dart';
import 'package:chinnari_chaduvu/services/progress_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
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

  group('Topic data integrity', () {
    test('has 26 unique topics including all 22 requested + 4 starter topics', () {
      expect(allTopics.length, 26);
      final ids = allTopics.map((t) => t.id).toSet();
      expect(ids.length, allTopics.length);
    });

    test('every topic has valid options and matching correctAnswer', () {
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
      }
    });

    test('every subject has at least one topic for both UKG and Class 1', () {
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

  group('AskAiService', () {
    final service = AskAiService();

    test('solves simple addition in Telugu', () {
      final answer = service.answerQuestion('2 + 3');
      expect(answer.titleTe, contains('5'));
      expect(answer.answerTe, contains('5'));
      expect(answer.matchedTopic?.id, 'c1_math_addition');
    });

    test('solves simple subtraction in Telugu', () {
      final answer = service.answerQuestion('5 - 2');
      expect(answer.titleTe, contains('3'));
      expect(answer.matchedTopic?.id, 'c1_math_subtraction');
    });

    test('matches English and Telugu topic keywords', () {
      final fruits = service.answerQuestion('tell me about fruits');
      expect(fruits.matchedTopic?.id, 'evs_fruits');

      final shapes = service.answerQuestion('ఆకారాలు');
      expect(shapes.matchedTopic?.id, 'c1_math_shapes');
    });
  });

  group('ProgressService', () {
    test('persists stars idempotently and supports reset', () async {
      final progress = ProgressService();
      await progress.init();
      expect(progress.totalStars, 0);

      final first = await progress.markTopicCompleted('evs_fruits');
      expect(first, isTrue);
      expect(progress.totalStars, 1);

      final duplicate = await progress.markTopicCompleted('evs_fruits');
      expect(duplicate, isFalse);
      expect(progress.totalStars, 1);

      await progress.resetAllProgress();
      expect(progress.totalStars, 0);
      expect(progress.completedTopicIds, isEmpty);
    });
  });

  testWidgets('Full learning flow: Home -> Class 1 -> Maths -> Lesson -> Quiz',
      (tester) async {
    final progress = ProgressService();
    await progress.init();

    await tester.pumpWidget(ChinnariChaduvuApp(progressService: progress));
    await tester.pumpAndSettle();

    expect(find.text('Chinnari Chaduvu'), findsOneWidget);
    expect(find.text('UKG'), findsOneWidget);
    expect(find.text('Class 1'), findsOneWidget);

    await tester.tap(find.text('Class 1'));
    await tester.pumpAndSettle();

    expect(find.text('Maths'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('EVS'), findsOneWidget);
    expect(find.text('Telugu'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Hindi'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Hindi'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Maths'),
      -180,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Maths'));
    await tester.pumpAndSettle();

    expect(find.text('1. Numbers 1–10'), findsOneWidget);
    await tester.tap(find.text('1. Numbers 1–10'));
    await tester.pumpAndSettle();

    expect(find.text('Numbers 1–10'), findsOneWidget);
    expect(find.text('వినండి (Listen)'), findsOneWidget);

    // Scroll to Try Yourself button and open quiz
    final tryBtn = find.text('Try Yourself! (ప్రయత్నించు)');
    await tester.ensureVisible(tryBtn);
    await tester.tap(tryBtn);
    await tester.pumpAndSettle();

    // Tap wrong answer ('3') -> Malli try chey
    await tester.tap(find.text('3'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Malli try chey!'), findsOneWidget);

    // Tap right answer ('5') -> star awarded + Shabash
    await tester.tap(find.text('5'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('Shabash!'), findsOneWidget);
    expect(progress.totalStars, 1);
  });

  testWidgets('Ask AI screen answers text questions in Telugu', (tester) async {
    final progress = ProgressService();
    await progress.init();

    await tester.pumpWidget(ChinnariChaduvuApp(progressService: progress));
    await tester.pumpAndSettle();

    final askButton = find.text('Ask AI — ఏదైనా అడుగు');
    await tester.ensureVisible(askButton);
    await tester.tap(askButton);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '2 + 3');
    await tester.tap(find.text('అడుగు'));
    await tester.pumpAndSettle();

    expect(find.textContaining('కూడిక సమాధానం: 5'), findsOneWidget);
  });
}
