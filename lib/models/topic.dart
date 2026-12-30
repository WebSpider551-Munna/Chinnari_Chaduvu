import 'package:material_ui/material_ui.dart';

/// Visual layout styles used by InfographicCard without external images.
enum VisualType {
  tiles,
  equation,
  shapes,
  compare,
  sequence,
  swatches,
  pointer,
}

class ClassLevels {
  static const String ukg = 'UKG';
  static const String class1 = 'Class 1';
  static const String both = 'UKG & Class 1';

  static const List<String> selectable = [ukg, class1];
}

class SubjectInfo {
  final String name;
  final String teluguName;
  final String emoji;
  final Color color;
  final Color lightBackground;

  const SubjectInfo({
    required this.name,
    required this.teluguName,
    required this.emoji,
    required this.color,
    required this.lightBackground,
  });
}

class VisualItem {
  final String emoji;
  final String label;
  final String subLabel;
  final Color? color;
  final String? shapeKey;
  final double emojiScale;

  const VisualItem({
    required this.emoji,
    required this.label,
    this.subLabel = '',
    this.color,
    this.shapeKey,
    this.emojiScale = 1.0,
  });
}

class TopicVisualData {
  final VisualType type;
  final String heroEmoji;
  final Color accentColor;
  final List<VisualItem> items;
  final String? headerText;
  final String? equationLeft;
  final String? equationOperator;
  final String? equationRight;
  final String? equationResult;
  final String? footerText;

  const TopicVisualData({
    required this.type,
    required this.heroEmoji,
    required this.accentColor,
    required this.items,
    this.headerText,
    this.equationLeft,
    this.equationOperator,
    this.equationRight,
    this.equationResult,
    this.footerText,
  });
}

class PracticeOption {
  final String id;
  final String emoji;
  final String label;
  final Color? color;
  final String? shapeKey;

  const PracticeOption({
    required this.id,
    required this.emoji,
    required this.label,
    this.color,
    this.shapeKey,
  });
}

/// A single picture-based MCQ inside a topic's randomized mini-quiz pool.
class QuizQuestion {
  final String question;
  final List<PracticeOption> options;
  final String correctAnswer;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

/// Core learning topic model matching the required schema plus an extensible
/// `extraQuestions` pool for 3-question randomized mini-quizzes.
class Topic {
  final String id;
  final String classLevel;
  final String subject;
  final String titleEn;
  final String titleTe;
  final TopicVisualData visualData;
  final String explanationTe;
  final String explanationEn;
  final String practiceQuestion;
  final List<PracticeOption> options;
  final String correctAnswer;
  final List<QuizQuestion> extraQuestions;
  final List<String> keywords;

  const Topic({
    required this.id,
    required this.classLevel,
    required this.subject,
    required this.titleEn,
    required this.titleTe,
    required this.visualData,
    required this.explanationTe,
    required this.explanationEn,
    required this.practiceQuestion,
    required this.options,
    required this.correctAnswer,
    this.extraQuestions = const [],
    this.keywords = const [],
  });

  bool appliesToClass(String selectedClass) {
    return classLevel == ClassLevels.both || classLevel == selectedClass;
  }

  /// Primary question followed by any extra questions in the topic's pool.
  List<QuizQuestion> get allQuestions => [
        QuizQuestion(
          question: practiceQuestion,
          options: options,
          correctAnswer: correctAnswer,
        ),
        ...extraQuestions,
      ];

  /// Export map using exact snake_case keys requested for future extensibility.
  Map<String, dynamic> toMetadataMap() {
    return {
      'id': id,
      'class': classLevel,
      'subject': subject,
      'title_en': titleEn,
      'title_te': titleTe,
      'explanation_te': explanationTe,
      'explanation_en': explanationEn,
      'practice_question': practiceQuestion,
      'options': options.map((o) => '${o.id}:${o.label}').toList(),
      'correct_answer': correctAnswer,
    };
  }
}
