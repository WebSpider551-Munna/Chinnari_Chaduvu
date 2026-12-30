import 'dart:convert';
import 'dart:io';

import '../data/spelling_words.dart';
import '../data/topics.dart';
import '../models/topic.dart';
import '../theme/app_theme.dart';

/// Structured response rendered on the Ask AI screen.
class AskAiAnswer {
  final String titleTe;
  final String answerTe;
  final TopicVisualData visualData;
  final Topic? matchedTopic;
  final bool fromOnlineProxy;

  const AskAiAnswer({
    required this.titleTe,
    required this.answerTe,
    required this.visualData,
    this.matchedTopic,
    this.fromOnlineProxy = false,
  });
}

/// Smarter offline, kid-safe Q&A engine for Study Buddy (no API key needed!).
/// Supports:
/// - Simple +, -, × arithmetic
/// - Multiplication tables of 1–5
/// - Before / after / between number questions
/// - Bigger / smaller / more / less comparisons
/// - Letter-by-letter spelling helper
/// - Keyword & Telugu/English matching across all 42 topics
/// - Optional parent-enabled HTTPS proxy mode with graceful offline fallback
class AskAiService {
  static const List<String> starterSuggestions = [
    '2 + 3',
    'Table of 2',
    'After 12',
    'Bigger 7 or 4',
    'Spell Mango',
    'Fruits',
    'Shapes',
    'Vowels',
  ];

  static final RegExp _mathRegex = RegExp(
    r'(\d{1,2})\s*(\+|plus|add|\-|minus|take away|x|×|\*|times|multiply by)\s*(\d{1,2})',
    caseSensitive: false,
  );

  static final RegExp _tableRegex = RegExp(
    r'(?:table(?:\s+of)?|tables(?:\s+of)?|ఎక్కం|ఎక్కాలు)\s*([1-5])\b|\b([1-5])\s*(?:table|tables|times table|ఎక్కం|ఎక్కాలు)',
    caseSensitive: false,
  );

  static final RegExp _betweenRegex = RegExp(
    r'(?:between|మధ్యలో?)\s*(\d{1,2})\s*(?:and|&|,|మరియు)\s*(\d{1,2})',
    caseSensitive: false,
  );

  static final RegExp _afterRegex = RegExp(
    r'(?:what\s+comes\s+)?(?:after|next(?:\s+number)?(?:\s+after)?)\s+(\d{1,2})|(\d{1,2})\s*(?:తర్వాత|tarvata)',
    caseSensitive: false,
  );

  static final RegExp _beforeRegex = RegExp(
    r'(?:what\s+comes\s+)?(?:before|previous(?:\s+number)?(?:\s+before)?)\s+(\d{1,2})|(\d{1,2})\s*(?:ముందు|mundu)',
    caseSensitive: false,
  );

  static final RegExp _compareRegex = RegExp(
    r'(bigger|larger|greater|more|big|smaller|less|fewer|small|పెద్ద|చిన్న|ఎక్కువ|తక్కువ)[^0-9]{0,24}(\d{1,3})\s*(?:or|vs|and|,|leka|లేదా)\s*(\d{1,3})',
    caseSensitive: false,
  );

  static final RegExp _spellRegex = RegExp(
    r'(?:spell(?:ing)?(?:\s+of)?|how\s+to\s+spell)\s+([a-zA-Z]{2,14})',
    caseSensitive: false,
  );

  /// Queries optional parent-configured HTTPS proxy if enabled, always falling
  /// back seamlessly to the rich offline engine if disabled, invalid, or offline.
  Future<AskAiAnswer> answerQuestionAsync(
    String rawQuery, {
    bool onlineEnabled = false,
    String proxyUrl = '',
  }) async {
    final trimmedQuery = rawQuery.trim();
    final trimmedUrl = proxyUrl.trim();
    if (onlineEnabled &&
        trimmedQuery.isNotEmpty &&
        trimmedUrl.toLowerCase().startsWith('https://')) {
      final onlineAnswer = await _tryOnlineProxy(trimmedQuery, trimmedUrl);
      if (onlineAnswer != null) return onlineAnswer;
    }
    return answerQuestion(trimmedQuery);
  }

  Future<AskAiAnswer?> _tryOnlineProxy(String query, String proxyUrl) async {
    HttpClient? client;
    try {
      final uri = Uri.tryParse(proxyUrl);
      if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;

      client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
      final req = await client.postUrl(uri);
      req.headers.contentType = ContentType.json;
      req.write(
        jsonEncode({
          'question': query,
          'language': 'te',
          'audience': 'ukg_class1',
          'max_lines': 3,
        }),
      );
      final resp = await req.close().timeout(const Duration(seconds: 5));
      if (resp.statusCode < 200 || resp.statusCode >= 300) return null;

      final body = await resp.transform(utf8.decoder).join();
      final decoded = jsonDecode(body);
      if (decoded is! Map) return null;

      final title = (decoded['title_te'] ?? decoded['title'] ?? 'Study Buddy AI')
          .toString()
          .trim();
      final answer = (decoded['answer_te'] ?? decoded['answer'] ?? '')
          .toString()
          .trim();
      if (answer.isEmpty) return null;

      final threeLines = answer
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .take(3)
          .join('\n');

      return AskAiAnswer(
        titleTe: title.isEmpty ? 'Study Buddy జవాబు 🦁' : title,
        answerTe: threeLines,
        fromOnlineProxy: true,
        visualData: const TopicVisualData(
          type: VisualType.tiles,
          heroEmoji: '☁️',
          accentColor: AppColors.askAi,
          headerText: 'Parent Proxy AI Answer',
          items: [
            VisualItem(emoji: '🦁', label: 'Buddy', subLabel: 'తెలుగు'),
            VisualItem(emoji: '✨', label: 'Simple', subLabel: 'సులభం'),
          ],
        ),
      );
    } catch (_) {
      return null;
    } finally {
      client?.close(force: true);
    }
  }

  AskAiAnswer answerQuestion(String rawQuery) {
    final query = rawQuery.trim();
    if (query.isEmpty) {
      return const AskAiAnswer(
        titleTe: 'ఏదైనా అడుగు చిన్నారి! 🦁',
        answerTe:
            'పైన మైక్ నొక్కి మాట్లాడు లేదా కింద బాక్స్‌లో రాయి.\n"2+3", "Table of 2", "After 12", "Bigger 7 or 4", "Spell Mango" అడిగి చూడు.\nనేను తెలుగులో బొమ్మతో సులభంగా చెప్తాను!',
        visualData: TopicVisualData(
          type: VisualType.tiles,
          heroEmoji: '🤖',
          accentColor: AppColors.askAi,
          headerText: 'మీ స్టడీ బడ్డీ సిద్ధంగా ఉంది!',
          items: [
            VisualItem(emoji: '➕', label: '2 + 3', subLabel: 'లెక్కలు'),
            VisualItem(emoji: '✖️', label: 'Table of 2', subLabel: 'ఎక్కాలు'),
            VisualItem(emoji: '↔️', label: 'After 12', subLabel: 'తర్వాత'),
            VisualItem(emoji: '🔤', label: 'Spell Mango', subLabel: 'స్పెల్లింగ్'),
          ],
        ),
      );
    }

    // 1. Multiplication tables of 1–5
    final tableMatch = _tableRegex.firstMatch(query);
    if (tableMatch != null) {
      final n = int.parse(tableMatch.group(1) ?? tableMatch.group(2)!);
      return _buildTableAnswer(n);
    }

    // 2. Simple math (+, -, ×)
    final mathMatch = _mathRegex.firstMatch(query);
    if (mathMatch != null) {
      return _buildArithmeticAnswer(mathMatch);
    }

    // 3. Before / After / Between
    final betweenMatch = _betweenRegex.firstMatch(query);
    if (betweenMatch != null) {
      final a = int.parse(betweenMatch.group(1)!);
      final b = int.parse(betweenMatch.group(2)!);
      return _buildBetweenAnswer(a, b);
    }
    final afterMatch = _afterRegex.firstMatch(query);
    if (afterMatch != null) {
      final n = int.parse(afterMatch.group(1) ?? afterMatch.group(2)!);
      return _buildAfterAnswer(n);
    }
    final beforeMatch = _beforeRegex.firstMatch(query);
    if (beforeMatch != null) {
      final n = int.parse(beforeMatch.group(1) ?? beforeMatch.group(2)!);
      return _buildBeforeAnswer(n);
    }

    // 4. Bigger / Smaller / More / Less comparisons
    final compareMatch = _compareRegex.firstMatch(query);
    if (compareMatch != null) {
      final word = compareMatch.group(1)!.toLowerCase();
      final a = int.parse(compareMatch.group(2)!);
      final b = int.parse(compareMatch.group(3)!);
      return _buildCompareAnswer(word, a, b);
    }

    // 5. Spelling helper
    final spellMatch = _spellRegex.firstMatch(query);
    if (spellMatch != null) {
      final word = spellMatch.group(1)!;
      return _buildSpellingAnswer(word);
    }

    // 6. Match against all 42 topics (English, Telugu, keywords, subject).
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

    // 7. Friendly fallback guiding the child to working examples.
    return const AskAiAnswer(
      titleTe: 'మళ్ళీ సులభంగా అడుగు చిన్నారి! 🌈',
      answerTe:
          'దాని గురించి నాకు ఇంకా పాఠం దొరకలేదు.\n"Table of 2", "After 12", "Bigger 7 or 4", లేదా "Spell Mango" అని అడిగి చూడు.\nనేను వెంటనే బొమ్మతో తెలుగులో చెప్తాను!',
      visualData: TopicVisualData(
        type: VisualType.tiles,
        heroEmoji: '💡',
        accentColor: AppColors.askAi,
        headerText: 'ఇలా అడిగి చూడండి',
        items: [
          VisualItem(emoji: '✖️', label: 'Table of 3', subLabel: 'ఎక్కాలు'),
          VisualItem(emoji: '↔️', label: 'Before 8', subLabel: 'ముందు'),
          VisualItem(emoji: '⚖️', label: 'Bigger 9 or 5', subLabel: 'పోలిక'),
          VisualItem(emoji: '🔤', label: 'Spell Lion', subLabel: 'స్పెల్లింగ్'),
        ],
      ),
    );
  }

  AskAiAnswer _buildTableAnswer(int n) {
    final items = List.generate(10, (i) {
      final m = i + 1;
      return VisualItem(
        emoji: '$m',
        label: '$n × $m',
        subLabel: '= ${n * m}',
      );
    });
    return AskAiAnswer(
      titleTe: '$n వ ఎక్కం (Table of $n) 🎯',
      answerTe:
          'ఇదిగో $n వ ఎక్కం! ప్రతిసారి $n కలుపుకుంటూ చెప్పు.\n$n×1=$n, $n×2=${n * 2}, $n×3=${n * 3}, $n×4=${n * 4}, $n×5=${n * 5}...\nకింద ప్రతి కార్డు నొక్కి గట్టిగా చదివి చూడు!',
      visualData: TopicVisualData(
        type: VisualType.tiles,
        heroEmoji: '✖️',
        accentColor: AppColors.maths,
        headerText: 'Table of $n ($n వ ఎక్కం)',
        items: items,
      ),
      matchedTopic: _findTopic('c1_math_addition'),
    );
  }

  AskAiAnswer _buildArithmeticAnswer(RegExpMatch m) {
    final a = int.parse(m.group(1)!);
    final opRaw = m.group(2)!.toLowerCase();
    final b = int.parse(m.group(3)!);

    if (opRaw == '+' || opRaw == 'plus' || opRaw == 'add') {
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
        matchedTopic: _findTopic('c1_math_addition'),
      );
    }

    if (opRaw == 'x' ||
        opRaw == '×' ||
        opRaw == '*' ||
        opRaw == 'times' ||
        opRaw == 'multiply by') {
      final result = a * b;
      return AskAiAnswer(
        titleTe: 'గుణకారం సమాధానం: $result 🎉',
        answerTe:
            '$a ని $b సార్లు కలిపితే $result వస్తుంది!\nఉదాహరణకు $b గుంపులలో ఒక్కోదానికి $a చొప్పున లెక్కించు.\n$a × $b = $result. రోర్! శభాష్!',
        visualData: TopicVisualData(
          type: VisualType.equation,
          heroEmoji: '✖️',
          accentColor: AppColors.maths,
          headerText: 'గుణకారం చేసి చూద్దాం!',
          equationLeft: '$a',
          equationOperator: '×',
          equationRight: '$b',
          equationResult: '$result',
          items: const [],
          footerText: '$a × $b = $result',
        ),
        matchedTopic: _findTopic('c1_math_addition'),
      );
    }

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
      matchedTopic: _findTopic('c1_math_subtraction'),
    );
  }

  AskAiAnswer _buildAfterAnswer(int n) {
    final prev = n > 0 ? n - 1 : 0;
    final next = n + 1;
    return AskAiAnswer(
      titleTe: '$n తర్వాత వచ్చే సంఖ్య: $next ⭐',
      answerTe:
          '$n తర్వాత $next వస్తుంది!\n$n కి 1 కలిపితే పక్కనే వచ్చే సంఖ్య $next దొరుకుతుంది.\nవరుస: $prev → $n → $next. చాలా బాగుంది!',
      visualData: TopicVisualData(
        type: VisualType.sequence,
        heroEmoji: '➡️',
        accentColor: AppColors.maths,
        headerText: 'తర్వాత సంఖ్య (After)',
        items: [
          VisualItem(
            emoji: '$n',
            label: 'Number',
            subLabel: 'సంఖ్య',
            color: AppColors.highlightYellow,
          ),
          VisualItem(
            emoji: '$next',
            label: 'After',
            subLabel: 'తర్వాత!',
            color: AppColors.success.withValues(alpha: 0.25),
          ),
        ],
      ),
      matchedTopic: _findTopic('c1_math_before_after'),
    );
  }

  AskAiAnswer _buildBeforeAnswer(int n) {
    if (n <= 0) {
      return AskAiAnswer(
        titleTe: '0 కి ముందు సంఖ్య ఉండదు 😊',
        answerTe:
            'మనం లెక్కింపు 0 లేదా 1 నుండి మొదలుపెడతాము.\n1 కి ముందు 0 వస్తుంది, 2 కి ముందు 1 వస్తుంది.\nమరో సంఖ్య అడిగి చూడు!',
        visualData: TopicVisualData(
          type: VisualType.sequence,
          heroEmoji: '⬅️',
          accentColor: AppColors.maths,
          headerText: 'ముందు సంఖ్య (Before)',
          items: [
            VisualItem(emoji: '0', label: 'Start', subLabel: 'మొదలు'),
            VisualItem(emoji: '1', label: 'Next', subLabel: 'తర్వాత'),
          ],
        ),
        matchedTopic: _findTopic('c1_math_before_after'),
      );
    }
    final before = n - 1;
    return AskAiAnswer(
      titleTe: '$n కి ముందు వచ్చే సంఖ్య: $before ⭐',
      answerTe:
          '$n కి ముందు $before వస్తుంది!\n$n నుండి 1 వెనక్కి వెళ్తే $before దొరుకుతుంది.\nవరుస: $before → $n. శభాష్!',
      visualData: TopicVisualData(
        type: VisualType.sequence,
        heroEmoji: '⬅️',
        accentColor: AppColors.maths,
        headerText: 'ముందు సంఖ్య (Before)',
        items: [
          VisualItem(
            emoji: '$before',
            label: 'Before',
            subLabel: 'ముందు!',
            color: AppColors.success.withValues(alpha: 0.25),
          ),
          VisualItem(
            emoji: '$n',
            label: 'Number',
            subLabel: 'సంఖ్య',
            color: AppColors.highlightYellow,
          ),
        ],
      ),
      matchedTopic: _findTopic('c1_math_before_after'),
    );
  }

  AskAiAnswer _buildBetweenAnswer(int a, int b) {
    final low = a <= b ? a : b;
    final high = a <= b ? b : a;
    if (high - low == 2) {
      final mid = low + 1;
      return AskAiAnswer(
        titleTe: '$low మరియు $high మధ్యలో: $mid ⭐',
        answerTe:
            '$low కి, $high కి మధ్యలో దాక్కున్న సంఖ్య $mid!\n$low తర్వాత $mid, $mid తర్వాత $high వస్తాయి.\nవరుస: $low → $mid → $high!',
        visualData: TopicVisualData(
          type: VisualType.sequence,
          heroEmoji: '↔️',
          accentColor: AppColors.maths,
          headerText: 'మధ్య సంఖ్య (Between)',
          items: [
            VisualItem(emoji: '$low', label: 'Before', subLabel: 'ముందు'),
            VisualItem(
              emoji: '$mid',
              label: 'Between',
              subLabel: 'మధ్యలో!',
              color: AppColors.highlightYellow,
            ),
            VisualItem(emoji: '$high', label: 'After', subLabel: 'తర్వాత'),
          ],
        ),
        matchedTopic: _findTopic('ukg_math_missing_numbers'),
      );
    }
    final mids = <int>[];
    for (int x = low + 1; x < high && mids.length < 6; x++) {
      mids.add(x);
    }
    final midText = mids.isEmpty ? 'ఏ సంఖ్య లేదు' : mids.join(', ');
    return AskAiAnswer(
      titleTe: '$low మరియు $high మధ్య సంఖ్యలు',
      answerTe:
          '$low మరియు $high మధ్యలో వచ్చేవి: $midText.\nవరుసగా లెక్కించుకుంటూ వెళ్తే ఈ సంఖ్యలు అన్నీ దొరుకుతాయి!',
      visualData: TopicVisualData(
        type: VisualType.tiles,
        heroEmoji: '🔢',
        accentColor: AppColors.maths,
        headerText: 'మధ్యలో ఉన్న సంఖ్యలు',
        items: mids.isEmpty
            ? [const VisualItem(emoji: '🙂', label: 'None', subLabel: 'లేవు')]
            : mids.map((v) => VisualItem(emoji: '⭐', label: '$v')).toList(),
      ),
      matchedTopic: _findTopic('ukg_math_missing_numbers'),
    );
  }

  AskAiAnswer _buildCompareAnswer(String word, int a, int b) {
    final askSmaller = word.contains('small') ||
        word.contains('less') ||
        word.contains('few') ||
        word.contains('చిన్న') ||
        word.contains('తక్కువ');
    if (a == b) {
      return AskAiAnswer(
        titleTe: '$a మరియు $b సమానం (=)! 🤝',
        answerTe:
            'రెండు సంఖ్యలూ ఒకటే! $a = $b.\nఅందుకే ఏదీ పెద్దది కాదు, ఏదీ చిన్నది కాదు.',
        visualData: TopicVisualData(
          type: VisualType.compare,
          heroEmoji: '⚖️',
          accentColor: AppColors.maths,
          headerText: 'సమాన సంఖ్యలు (Equal)',
          items: [
            VisualItem(emoji: '$a', label: 'Same', subLabel: 'సమానం'),
            VisualItem(emoji: '$b', label: 'Same', subLabel: 'సమానం'),
          ],
        ),
        matchedTopic: _findTopic('c1_math_more_less'),
      );
    }
    final big = a > b ? a : b;
    final small = a > b ? b : a;
    final winner = askSmaller ? small : big;
    final labelTe = askSmaller ? 'చిన్నది (Smaller)' : 'పెద్దది (Bigger)';

    return AskAiAnswer(
      titleTe: '$labelTe: $winner ⭐',
      answerTe:
          '$a మరియు $b లో $big పెద్దది, $small చిన్నది!\nనీ ప్రశ్న ప్రకారం సమాధానం: $winner.\nలెక్కించేటప్పుడు తర్వాత వచ్చే సంఖ్య ఎప్పుడూ పెద్దది!',
      visualData: TopicVisualData(
        type: VisualType.compare,
        heroEmoji: '⚖️',
        accentColor: AppColors.maths,
        headerText: 'సంఖ్యలను పోల్చుదాం',
        items: [
          VisualItem(
            emoji: '$big',
            label: 'Bigger (పెద్దది)',
            subLabel: 'ఎక్కువ',
            color: AppColors.success.withValues(alpha: 0.16),
            emojiScale: 1.25,
          ),
          VisualItem(
            emoji: '$small',
            label: 'Smaller (చిన్నది)',
            subLabel: 'తక్కువ',
            color: AppColors.highlightYellow.withValues(alpha: 0.55),
            emojiScale: 0.85,
          ),
        ],
        footerText: '$big > $small   |   $small < $big',
      ),
      matchedTopic: _findTopic('c1_math_more_less'),
    );
  }

  AskAiAnswer _buildSpellingAnswer(String rawWord) {
    final key = rawWord.toLowerCase();
    final entry = spellingDictionary[key];
    final upper = entry?.word ?? rawWord.toUpperCase();
    final emoji = entry?.emoji ?? '🔤';
    final meaning = entry != null ? ' (${entry.telugu})' : '';
    final letters = upper.split('');
    final spaced = letters.join(' - ');

    return AskAiAnswer(
      titleTe: '$emoji $upper$meaning స్పెల్లింగ్',
      answerTe:
          '$upper స్పెల్లింగ్: $spaced!\nప్రతి అక్షరం మీద నొక్కి గట్టిగా చదివి చూడు.\nఇలా రెండుసార్లు చెబితే త్వరగా గుర్తుంటుంది!',
      visualData: TopicVisualData(
        type: VisualType.tiles,
        heroEmoji: emoji,
        accentColor: AppColors.english,
        headerText: 'Spell: $upper$meaning',
        items: [
          for (int i = 0; i < letters.length; i++)
            VisualItem(
              emoji: letters[i],
              label: '${i + 1}',
              subLabel: 'అక్షరం',
            ),
        ],
        footerText: spaced,
      ),
      matchedTopic: _findTopic('c1_eng_az_words'),
    );
  }

  Topic? _findTopic(String id) {
    for (final t in allTopics) {
      if (t.id == id) return t;
    }
    return allTopics.isNotEmpty ? allTopics.first : null;
  }
}
