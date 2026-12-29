import 'package:chinnari_chaduvu/data/topics.dart';
import 'package:chinnari_chaduvu/main.dart';
import 'package:chinnari_chaduvu/models/topic.dart';
import 'package:chinnari_chaduvu/screens/home_screen.dart';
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

  group('Topic data integrity', () {
    test('has 26 unique topics including all 22 requested + 4 starter topics',
        () {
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

  group('ProgressService & audio settings', () {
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

    test('persists bilingual voice language, speed, and mute settings',
        () async {
      final progress = ProgressService();
      await progress.init();

      await progress.setVoiceLanguage(TtsService.langEnglish);
      await progress.setSpeechSlow(true);
      await progress.setSoundEnabled(false);

      expect(progress.voiceLanguage, TtsService.langEnglish);
      expect(progress.speechSlow, isTrue);
      expect(progress.soundEnabled, isFalse);
      expect(TtsService.instance.isMuted, isTrue);
      expect(TtsService.instance.isSlow, isTrue);
      expect(TtsService.instance.isTeluguSelected, isFalse);

      // Restore defaults for subsequent tests
      await progress.setSoundEnabled(true);
      await progress.setVoiceLanguage(TtsService.langTelugu);
      await progress.setSpeechSlow(false);
    });
  });

  testWidgets('Full learning flow with v1.1 tap-to-hear & voice controls',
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

    expect(find.text('Chinnari Chaduvu'), findsOneWidget);
    await tester.tap(find.text('Class 1'));
    await tester.pumpAndSettle();

    expect(find.text('Maths'), findsOneWidget);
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

    await tester.tap(find.text('1. Numbers 1–10'));
    await tester.pumpAndSettle();

    // Tap-to-hear hint + bilingual controls present
    expect(find.textContaining('Tap any card to hear'), findsOneWidget);
    expect(find.text('TE తెలుగు'), findsOneWidget);
    expect(find.text('EN'), findsOneWidget);
    expect(find.text('🐢 Slow'), findsOneWidget);

    // Switch voice toggle to EN and verify Listen button updates
    final enChip = find.text('EN');
    await tester.ensureVisible(enChip);
    await tester.tap(enChip);
    await tester.pumpAndSettle();
    expect(find.text('Listen (English)'), findsOneWidget);

    // Switch back to Telugu
    await tester.tap(find.text('TE తెలుగు'));
    await tester.pumpAndSettle();
    expect(find.text('వినండి (Listen)'), findsOneWidget);

    // Open Try Yourself quiz
    final tryBtn = find.text('Try Yourself! (ప్రయత్నించు)');
    await tester.ensureVisible(tryBtn);
    await tester.tap(tryBtn);
    await tester.pumpAndSettle();

    // Tap wrong answer ('3') -> Malli try chey + shake
    await tester.tap(find.text('3'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.textContaining('Malli try chey!'), findsOneWidget);

    // Tap right answer ('5') -> star awarded + Shabash
    await tester.tap(find.text('5'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('Shabash!'), findsOneWidget);
    expect(progress.totalStars, 1);
  });

  testWidgets('Parent screen is protected by ParentGateDialog', (tester) async {
    final progress = ProgressService();
    await progress.init();

    await tester.pumpWidget(
      ChinnariChaduvuApp(
        progressService: progress,
        homeOverride: HomeScreen(progressService: progress),
      ),
    );
    await tester.pumpAndSettle();

    final parentBtn = find.text('Parent Screen');
    await tester.ensureVisible(parentBtn);
    await tester.tap(parentBtn);
    await tester.pumpAndSettle();

    expect(find.byType(ParentGateDialog), findsOneWidget);
    expect(find.text('Parents Only 🔒'), findsOneWidget);
  });

  testWidgets('Ask AI screen answers text questions in Telugu', (tester) async {
    final progress = ProgressService();
    await progress.init();

    await tester.pumpWidget(
      ChinnariChaduvuApp(
        progressService: progress,
        homeOverride: HomeScreen(progressService: progress),
      ),
    );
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

  testWidgets('Splash screen transitions to HomeScreen', (tester) async {
    final progress = ProgressService();
    await progress.init();

    await tester.pumpWidget(ChinnariChaduvuApp(progressService: progress));
    expect(find.text('Chinnari Chaduvu ✨'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();
    expect(find.text('UKG'), findsOneWidget);
    expect(find.text('Class 1'), findsOneWidget);
  });
}
