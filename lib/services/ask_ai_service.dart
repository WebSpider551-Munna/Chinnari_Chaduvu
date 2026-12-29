import '../data/topics.dart';
import '../models/topic.dart';
import '../theme/app_theme.dart';

/// Structured response rendered on the Ask AI screen.
class AskAiAnswer {
  final String titleTe;
  final String answerTe;
  final TopicVisualData visualData;
  final Topic? matchedTopic;

  const AskAiAnswer({
    required this.titleTe,
    required this.answerTe,
    required this.visualData,
    this.matchedTopic,
  });
}

/// Offline, kid-safe on-device Q&A engine for MVP (no API key or login needed).
/// Handles simple +/- arithmetic and matches questions against all topics in
/// lib/data/topics.dart using English, Telugu, and transliterated keywords.
class AskAiService {
  static const List<String> starterSuggestions = [
    '2 + 3',
    'Fruits',
    'Shapes',
    'Vowels',
    'Good Habits',
    'Animals',
    '5 - 2',
  ];

  static final RegExp _mathRegex = RegExp(
    r'(\d{1,2})\s*(\+|plus|add|\-|minus|take away)\s*(\d{1,2})',
    caseSensitive: false,
  );

  AskAiAnswer answerQuestion(String rawQuery) {
    final query = rawQuery.trim();
    if (query.isEmpty) {
      return const AskAiAnswer(
        titleTe: 'ఏదైనా అడుగు చిన్నారి! 😊',
        answerTe:
            'పైన మైక్ నొక్కి మాట్లాడు లేదా కింద బాక్స్‌లో రాయి.\nఉదాహరణకు: "2 + 3", "Fruits", "Shapes", "పండ్లు".\nనేను తెలుగులో సులభంగా చెప్తాను!',
        visualData: TopicVisualData(
          type: VisualType.tiles,
          heroEmoji: '🤖',
          accentColor: AppColors.askAi,
          headerText: 'మీ చిట్టి టీచర్ సిద్ధంగా ఉంది!',
          items: [
            VisualItem(emoji: '➕', label: '2 + 3', subLabel: 'లెక్కలు'),
            VisualItem(emoji: '🍎', label: 'Fruits', subLabel: 'పండ్లు'),
            VisualItem(emoji: '🔺', label: 'Shapes', subLabel: 'ఆకారాలు'),
            VisualItem(emoji: '🦁', label: 'Animals', subLabel: 'జంతువులు'),
          ],
        ),
      );
    }

    // 1. Check simple math question first (e.g., 2+3, 5 minus 2).
    final mathMatch = _mathRegex.firstMatch(query);
    if (mathMatch != null) {
      final a = int.parse(mathMatch.group(1)!);
      final opRaw = mathMatch.group(2)!.toLowerCase();
      final b = int.parse(mathMatch.group(3)!);
      final isAdd = opRaw == '+' || opRaw == 'plus' || opRaw == 'add';

      if (isAdd) {
        final result = a + b;
        final leftIcons = a <= 6 ? List.filled(a, '⭐').join() : '$a';
        final rightIcons = b <= 6 ? List.filled(b, '⭐').join() : '$b';
        return AskAiAnswer(
          titleTe: 'కూడిక సమాధానం: $result 🎉',
          answerTe:
              '$a కి $b కలిపితే $result వస్తుంది!\n$a గుంపులో ఇంకా $b వేసి వేళ్లతో లెక్కించి చూడు.\n$a + $b = $result. చాలా బాగుంది!',
          visualData: TopicVisualData(
            type: VisualType.equation,
            heroEmoji: '➕',
            accentColor: AppColors.maths,
            headerText: 'సరదాగా లెక్కిద్దాం!',
            equationLeft: '$leftIcons\n$a',
            equationOperator: '+',
            equationRight: '$rightIcons\n$b',
            equationResult: '$result',
            items: const [],
            footerText: '$a + $b = $result',
          ),
          matchedTopic: allTopics.firstWhere(
            (t) => t.id == 'c1_math_addition',
            orElse: () => allTopics.first,
          ),
        );
      } else {
        final big = a >= b ? a : b;
        final small = a >= b ? b : a;
        final result = big - small;
        final leftIcons = big <= 6 ? List.filled(big, '🎈').join() : '$big';
        final rightIcons = small <= 6 ? List.filled(small, '🎈').join() : '$small';
        return AskAiAnswer(
          titleTe: 'తీసివేత సమాధానం: $result 🎉',
          answerTe:
              '$big లో నుండి $small తీసేస్తే $result మిగులుతుంది!\n$big వస్తువులలో $small పక్కన పెట్టి మిగిలినవి లెక్కించు.\n$big − $small = $result. శభాష్!',
          visualData: TopicVisualData(
            type: VisualType.equation,
            heroEmoji: '➖',
            accentColor: AppColors.maths,
            headerText: 'తీసివేసి చూద్దాం!',
            equationLeft: '$leftIcons\n$big',
            equationOperator: '−',
            equationRight: '$rightIcons\n$small',
            equationResult: '$result',
            items: const [],
            footerText: '$big − $small = $result',
          ),
          matchedTopic: allTopics.firstWhere(
            (t) => t.id == 'c1_math_subtraction',
            orElse: () => allTopics.first,
          ),
        );
      }
    }

    // 2. Match against all topics (English, Telugu, keywords, subject).
    final normalized = query.toLowerCase();
    final tokens = normalized
        .split(RegExp(r'[\s,?.!]+'))
        .where((w) => w.length >= 2)
        .toList();

    Topic? bestTopic;
    int bestScore = 0;

    for (final topic in allTopics) {
      int score = 0;
      final titleEn = topic.titleEn.toLowerCase();
      final titleTe = topic.titleTe.toLowerCase();
      final subject = topic.subject.toLowerCase();
      final expEn = topic.explanationEn.toLowerCase();

      if (titleEn.contains(normalized) || titleTe.contains(normalized)) {
        score += 10;
      }
      for (final kw in topic.keywords) {
        final k = kw.toLowerCase();
        if (normalized.contains(k)) {
          score += 7;
        } else if (tokens.any((t) => k.contains(t) || t.contains(k))) {
          score += 3;
        }
      }
      for (final token in tokens) {
        if (titleEn.contains(token) || titleTe.contains(token)) score += 5;
        if (subject == token) score += 4;
        if (expEn.contains(token)) score += 1;
      }

      if (score > bestScore) {
        bestScore = score;
        bestTopic = topic;
      }
    }

    if (bestTopic != null && bestScore >= 3) {
      final threeLines = bestTopic.explanationTe
          .split('\n')
          .where((l) => l.trim().isNotEmpty)
          .take(3)
          .join('\n');
      return AskAiAnswer(
        titleTe: bestTopic.titleTe,
        answerTe: threeLines,
        visualData: bestTopic.visualData,
        matchedTopic: bestTopic,
      );
    }

    // 3. Friendly fallback guiding the child to a working topic.
    return const AskAiAnswer(
      titleTe: 'మళ్ళీ సులభంగా అడుగు చిన్నారి! 🌈',
      answerTe:
          'దాని గురించి నాకు ఇంకా పాఠం దొరకలేదు.\n"2+3", "Shapes", "Fruits", "Vowels" లేదా "Animals" అని అడిగి చూడు.\nనేను వెంటనే బొమ్మతో తెలుగులో చెప్తాను!',
      visualData: TopicVisualData(
        type: VisualType.tiles,
        heroEmoji: '💡',
        accentColor: AppColors.askAi,
        headerText: 'ఇలా అడిగి చూడండి',
        items: [
          VisualItem(emoji: '🔢', label: 'Numbers', subLabel: 'సంఖ్యలు'),
          VisualItem(emoji: '🎨', label: 'Colours', subLabel: 'రంగులు'),
          VisualItem(emoji: '🍎', label: 'Fruits', subLabel: 'పండ్లు'),
          VisualItem(emoji: '🐶', label: 'Animals', subLabel: 'జంతువులు'),
        ],
      ),
    );
  }
}
