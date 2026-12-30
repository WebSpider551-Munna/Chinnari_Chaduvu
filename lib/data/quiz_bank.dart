import 'dart:math';

import '../models/topic.dart';

/// Extra randomized picture-based quiz questions per topic ID so every topic
/// offers a fresh 3-question mini-quiz (1 primary question in topics.dart +
/// up to 2 extra questions here).
const Map<String, List<QuizQuestion>> extraQuestionsByTopicId = {
  'c1_math_numbers_1_10': [
    QuizQuestion(
      question: 'ఇక్కడ ఎన్ని నక్షత్రాలు ఉన్నాయి?\n⭐ ⭐ ⭐',
      options: [
        PracticeOption(id: '2', emoji: '2️⃣', label: '2'),
        PracticeOption(id: '3', emoji: '3️⃣', label: '3'),
        PracticeOption(id: '5', emoji: '5️⃣', label: '5'),
      ],
      correctAnswer: '3',
    ),
    QuizQuestion(
      question: 'మన రెండు చేతులకు కలిపి ఎన్ని వేళ్ళు?',
      options: [
        PracticeOption(id: '8', emoji: '8️⃣', label: '8'),
        PracticeOption(id: '10', emoji: '🔟', label: '10'),
        PracticeOption(id: '6', emoji: '6️⃣', label: '6'),
      ],
      correctAnswer: '10',
    ),
  ],
  'c1_math_numbers_11_20': [
    QuizQuestion(
      question: '10 కి 1 కలిపితే ఎంత వస్తుంది?',
      options: [
        PracticeOption(id: '11', emoji: '⭐', label: '11'),
        PracticeOption(id: '12', emoji: '🌟', label: '12'),
        PracticeOption(id: '9', emoji: '9️⃣', label: '9'),
      ],
      correctAnswer: '11',
    ),
    QuizQuestion(
      question: '19 తర్వాత ఏ సంఖ్య వస్తుంది?',
      options: [
        PracticeOption(id: '18', emoji: '🔙', label: '18'),
        PracticeOption(id: '20', emoji: '🏆', label: '20'),
        PracticeOption(id: '15', emoji: '⭐', label: '15'),
      ],
      correctAnswer: '20',
    ),
  ],
  'c1_math_addition': [
    QuizQuestion(
      question: '3 + 2 ఎంత?  🍎🍎🍎 + 🍎🍎',
      options: [
        PracticeOption(id: '4', emoji: '4️⃣', label: '4'),
        PracticeOption(id: '5', emoji: '5️⃣', label: '5'),
        PracticeOption(id: '6', emoji: '6️⃣', label: '6'),
      ],
      correctAnswer: '5',
    ),
    QuizQuestion(
      question: 'కూడిక (Addition) గుర్తు ఏది?',
      options: [
        PracticeOption(id: 'plus', emoji: '➕', label: 'Plus (+)'),
        PracticeOption(id: 'minus', emoji: '➖', label: 'Minus (−)'),
      ],
      correctAnswer: 'plus',
    ),
  ],
  'c1_math_subtraction': [
    QuizQuestion(
      question: '5 − 2 = ?  🎈🎈🎈🎈🎈 − 🎈🎈',
      options: [
        PracticeOption(id: '2', emoji: '2️⃣', label: '2'),
        PracticeOption(id: '3', emoji: '3️⃣', label: '3'),
        PracticeOption(id: '4', emoji: '4️⃣', label: '4'),
      ],
      correctAnswer: '3',
    ),
    QuizQuestion(
      question: '3 ఆపిల్స్‌లో 1 తింటే ఎన్ని మిగులుతాయి?',
      options: [
        PracticeOption(id: '1', emoji: '1️⃣', label: '1'),
        PracticeOption(id: '2', emoji: '2️⃣', label: '2'),
        PracticeOption(id: '4', emoji: '4️⃣', label: '4'),
      ],
      correctAnswer: '2',
    ),
  ],
  'c1_math_shapes': [
    QuizQuestion(
      question: 'గుండ్రంగా ఉండే ఆకారం ఏది? (Round shape)',
      options: [
        PracticeOption(id: 'circle', emoji: '⭕', label: 'Circle'),
        PracticeOption(id: 'square', emoji: '⬜', label: 'Square'),
        PracticeOption(id: 'diamond', emoji: '💎', label: 'Diamond'),
      ],
      correctAnswer: 'circle',
    ),
    QuizQuestion(
      question: '4 సమాన భుజాలు ఉన్న ఆకారం ఏది?',
      options: [
        PracticeOption(id: 'triangle', emoji: '🔺', label: 'Triangle'),
        PracticeOption(id: 'square', emoji: '⬜', label: 'Square'),
        PracticeOption(id: 'circle', emoji: '⭕', label: 'Circle'),
      ],
      correctAnswer: 'square',
    ),
  ],
  'c1_math_big_small': [
    QuizQuestion(
      question: 'వీటిలో చిన్న పండు ఏది? (Which is SMALL?)',
      options: [
        PracticeOption(id: 'watermelon', emoji: '🍉', label: 'Watermelon'),
        PracticeOption(id: 'grape', emoji: '🍇', label: 'Grape (ద్రాక్ష)'),
      ],
      correctAnswer: 'grape',
    ),
    QuizQuestion(
      question: 'పెద్ద జంతువు: 🦁 Lion లేదా 🐭 Mouse?',
      options: [
        PracticeOption(id: 'lion', emoji: '🦁', label: 'Lion (సింహం)'),
        PracticeOption(id: 'mouse', emoji: '🐭', label: 'Mouse (ఎలుక)'),
      ],
      correctAnswer: 'lion',
    ),
  ],
  'c1_math_before_after': [
    QuizQuestion(
      question: '5 కి ముందు ఏ సంఖ్య వస్తుంది? (BEFORE 5)',
      options: [
        PracticeOption(id: '4', emoji: '4️⃣', label: '4'),
        PracticeOption(id: '6', emoji: '6️⃣', label: '6'),
        PracticeOption(id: '3', emoji: '3️⃣', label: '3'),
      ],
      correctAnswer: '4',
    ),
    QuizQuestion(
      question: '2 తర్వాత ఏ సంఖ్య వస్తుంది? (AFTER 2)',
      options: [
        PracticeOption(id: '1', emoji: '1️⃣', label: '1'),
        PracticeOption(id: '3', emoji: '3️⃣', label: '3'),
        PracticeOption(id: '5', emoji: '5️⃣', label: '5'),
      ],
      correctAnswer: '3',
    ),
  ],
  'c1_math_more_less': [
    QuizQuestion(
      question: 'ఏది తక్కువ (LESS)?',
      options: [
        PracticeOption(id: 'a', emoji: '🍎', label: '1 apple'),
        PracticeOption(id: 'b', emoji: '🍎🍎🍎🍎', label: '4 apples'),
      ],
      correctAnswer: 'a',
    ),
    QuizQuestion(
      question: '6 లేదా 2 — ఏది ఎక్కువ (MORE)?',
      options: [
        PracticeOption(id: '6', emoji: '6️⃣', label: '6'),
        PracticeOption(id: '2', emoji: '2️⃣', label: '2'),
      ],
      correctAnswer: '6',
    ),
  ],
  'ukg_math_counting_1_20': [
    QuizQuestion(
      question: 'ఎన్ని బంతులు ఉన్నాయి?\n⚽ ⚽',
      options: [
        PracticeOption(id: '2', emoji: '2️⃣', label: '2'),
        PracticeOption(id: '4', emoji: '4️⃣', label: '4'),
        PracticeOption(id: '5', emoji: '5️⃣', label: '5'),
      ],
      correctAnswer: '2',
    ),
    QuizQuestion(
      question: '10 ని తెలుగులో ఏమంటారు?',
      options: [
        PracticeOption(id: 'five', emoji: '5️⃣', label: 'ఐదు'),
        PracticeOption(id: 'ten', emoji: '🔟', label: 'పది'),
        PracticeOption(id: 'two', emoji: '2️⃣', label: 'రెండు'),
      ],
      correctAnswer: 'ten',
    ),
  ],
  'ukg_math_colours_shapes': [
    QuizQuestion(
      question: 'ఆపిల్ ఏ రంగులో ఉంటుంది?',
      options: [
        PracticeOption(id: 'red', emoji: '🍎', label: 'Red (ఎరుపు)'),
        PracticeOption(id: 'blue', emoji: '💧', label: 'Blue (నీలం)'),
        PracticeOption(id: 'purple', emoji: '🍇', label: 'Purple (ఊదా)'),
      ],
      correctAnswer: 'red',
    ),
    QuizQuestion(
      question: 'సూర్యుడు ఏ రంగులో ఉంటాడు?',
      options: [
        PracticeOption(id: 'yellow', emoji: '🌻', label: 'Yellow (పసుపు)'),
        PracticeOption(id: 'green', emoji: '🍃', label: 'Green (ఆకుపచ్చ)'),
      ],
      correctAnswer: 'yellow',
    ),
  ],
  'c1_eng_az_words': [
    QuizQuestion(
      question: 'A is for...?',
      options: [
        PracticeOption(id: 'apple', emoji: '🍎', label: 'Apple'),
        PracticeOption(id: 'dog', emoji: '🐶', label: 'Dog'),
        PracticeOption(id: 'sun', emoji: '☀️', label: 'Sun'),
      ],
      correctAnswer: 'apple',
    ),
    QuizQuestion(
      question: 'S తో మొదలయ్యే పదం ఏది?',
      options: [
        PracticeOption(id: 'sun', emoji: '☀️', label: 'Sun'),
        PracticeOption(id: 'fish', emoji: '🐟', label: 'Fish'),
        PracticeOption(id: 'cat', emoji: '🐱', label: 'Cat'),
      ],
      correctAnswer: 'sun',
    ),
  ],
  'c1_eng_vowels': [
    QuizQuestion(
      question: 'ఇంగ్లీష్‌లో మొత్తం ఎన్ని Vowels ఉన్నాయి?',
      options: [
        PracticeOption(id: '3', emoji: '3️⃣', label: '3'),
        PracticeOption(id: '5', emoji: '5️⃣', label: '5'),
        PracticeOption(id: '10', emoji: '🔟', label: '10'),
      ],
      correctAnswer: '5',
    ),
    QuizQuestion(
      question: 'U is for...?',
      options: [
        PracticeOption(id: 'umbrella', emoji: '☂️', label: 'Umbrella'),
        PracticeOption(id: 'ball', emoji: '⚽', label: 'Ball'),
        PracticeOption(id: 'cat', emoji: '🐱', label: 'Cat'),
      ],
      correctAnswer: 'umbrella',
    ),
  ],
  'c1_eng_3_letter_words': [
    QuizQuestion(
      question: 'D - O - G అంటే ఏది?',
      options: [
        PracticeOption(id: 'dog', emoji: '🐶', label: 'DOG (కుక్క)'),
        PracticeOption(id: 'bus', emoji: '🚌', label: 'BUS (బస్సు)'),
        PracticeOption(id: 'pen', emoji: '🖊️', label: 'PEN (పెన్)'),
      ],
      correctAnswer: 'dog',
    ),
    QuizQuestion(
      question: 'పగలు వెలుగునిచ్చే S - U - N ఏది?',
      options: [
        PracticeOption(id: 'sun', emoji: '☀️', label: 'SUN'),
        PracticeOption(id: 'cat', emoji: '🐱', label: 'CAT'),
        PracticeOption(id: 'bat', emoji: '🦇', label: 'BAT'),
      ],
      correctAnswer: 'sun',
    ),
  ],
  'c1_eng_opposites': [
    QuizQuestion(
      question: 'Day (పగలు) కి వ్యతిరేక పదం ఏది?',
      options: [
        PracticeOption(id: 'night', emoji: '🌙', label: 'Night (రాత్రి)'),
        PracticeOption(id: 'fast', emoji: '🐇', label: 'Fast (వేగం)'),
      ],
      correctAnswer: 'night',
    ),
    QuizQuestion(
      question: 'Happy (సంతోషం) కి వ్యతిరేకం?',
      options: [
        PracticeOption(id: 'sad', emoji: '😢', label: 'Sad (బాధ)'),
        PracticeOption(id: 'up', emoji: '⬆️', label: 'Up (పైన)'),
      ],
      correctAnswer: 'sad',
    ),
  ],
  'c1_eng_this_that': [
    QuizQuestion(
      question: 'దగ్గరగా చేతిలో ఉన్న ఆపిల్ కోసం? 👇🍎',
      options: [
        PracticeOption(id: 'this', emoji: '👇', label: 'This is an apple'),
        PracticeOption(id: 'that', emoji: '👉', label: 'That is an apple'),
      ],
      correctAnswer: 'this',
    ),
    QuizQuestion(
      question: 'దూరంగా ఉన్న చెట్టు కోసం? 👉 ··· 🌳',
      options: [
        PracticeOption(id: 'this', emoji: '👇', label: 'This is a tree'),
        PracticeOption(id: 'that', emoji: '👉', label: 'That is a tree'),
      ],
      correctAnswer: 'that',
    ),
  ],
  'ukg_eng_capital_az': [
    QuizQuestion(
      question: 'వీటిలో Capital (పెద్ద) అక్షరం ఏది?',
      options: [
        PracticeOption(id: 'a', emoji: '🅰️', label: 'A'),
        PracticeOption(id: 'c', emoji: '🔹', label: 'c'),
        PracticeOption(id: 'd', emoji: '🔹', label: 'd'),
      ],
      correctAnswer: 'a',
    ),
    QuizQuestion(
      question: 'ఇంగ్లీష్‌లో మొత్తం ఎన్ని అక్షరాలు?',
      options: [
        PracticeOption(id: '20', emoji: '🔢', label: '20'),
        PracticeOption(id: '26', emoji: '🎉', label: '26'),
      ],
      correctAnswer: '26',
    ),
  ],
  'ukg_eng_small_az': [
    QuizQuestion(
      question: '"A" కి చిన్న అక్షరం ఏది?',
      options: [
        PracticeOption(id: 'a', emoji: '⭐', label: 'a'),
        PracticeOption(id: 'b', emoji: '🔤', label: 'b'),
      ],
      correctAnswer: 'a',
    ),
    QuizQuestion(
      question: '"B" కి చిన్న అక్షరం ఏది?',
      options: [
        PracticeOption(id: 'b', emoji: '⭐', label: 'b'),
        PracticeOption(id: 'e', emoji: '🔤', label: 'e'),
      ],
      correctAnswer: 'b',
    ),
  ],
  'evs_my_body': [
    QuizQuestion(
      question: 'మనం దేనితో చూస్తాము? (See with...)',
      options: [
        PracticeOption(id: 'eyes', emoji: '👀', label: 'Eyes (కళ్ళు)'),
        PracticeOption(id: 'hands', emoji: '✋', label: 'Hands (చేతులు)'),
      ],
      correctAnswer: 'eyes',
    ),
    QuizQuestion(
      question: 'వాసన దేనితో పీలుస్తాము?',
      options: [
        PracticeOption(id: 'nose', emoji: '👃', label: 'Nose (ముక్కు)'),
        PracticeOption(id: 'ears', emoji: '👂', label: 'Ears (చెవులు)'),
      ],
      correctAnswer: 'nose',
    ),
  ],
  'evs_fruits': [
    QuizQuestion(
      question: 'పసుపు రంగులో పొడవుగా ఉండే పండు ఏది?',
      options: [
        PracticeOption(id: 'banana', emoji: '🍌', label: 'Banana (అరటి)'),
        PracticeOption(id: 'apple', emoji: '🍎', label: 'Apple (ఆపిల్)'),
      ],
      correctAnswer: 'banana',
    ),
    QuizQuestion(
      question: 'చిన్న చిన్న గుత్తులుగా ఉండే పండు?',
      options: [
        PracticeOption(id: 'grapes', emoji: '🍇', label: 'Grapes (ద్రాక్ష)'),
        PracticeOption(id: 'orange', emoji: '🍊', label: 'Orange (నారింజ)'),
      ],
      correctAnswer: 'grapes',
    ),
  ],
  'evs_vegetables': [
    QuizQuestion(
      question: 'ఎరుపు రంగులో గుండ్రంగా ఉండే కూరగాయ?',
      options: [
        PracticeOption(id: 'tomato', emoji: '🍅', label: 'Tomato (టమాట)'),
        PracticeOption(id: 'potato', emoji: '🥔', label: 'Potato (బంగాళాదుంప)'),
      ],
      correctAnswer: 'tomato',
    ),
    QuizQuestion(
      question: 'ఊదా రంగులో ఉండే కూరగాయ ఏది?',
      options: [
        PracticeOption(id: 'brinjal', emoji: '🍆', label: 'Brinjal (వంకాయ)'),
        PracticeOption(id: 'broccoli', emoji: '🥦', label: 'Broccoli'),
      ],
      correctAnswer: 'brinjal',
    ),
  ],
  'evs_animals': [
    QuizQuestion(
      question: 'అడవికి రాజు ఎవరు? (King of the jungle)',
      options: [
        PracticeOption(id: 'lion', emoji: '🦁', label: 'Lion (సింహం)'),
        PracticeOption(id: 'cat', emoji: '🐱', label: 'Cat (పిల్లి)'),
      ],
      correctAnswer: 'lion',
    ),
    QuizQuestion(
      question: 'చెట్లపై దూకే అల్లరి జంతువు ఏది?',
      options: [
        PracticeOption(id: 'monkey', emoji: '🐒', label: 'Monkey (కోతి)'),
        PracticeOption(id: 'cow', emoji: '🐮', label: 'Cow (ఆవు)'),
      ],
      correctAnswer: 'monkey',
    ),
  ],
  'evs_good_habits': [
    QuizQuestion(
      question: 'రోజు ఎన్నిసార్లు పళ్ళు తోముకోవాలి?',
      options: [
        PracticeOption(id: '2', emoji: '🪥', label: 'Twice (2 సార్లు)'),
        PracticeOption(id: '0', emoji: '🙅', label: 'Never'),
      ],
      correctAnswer: '2',
    ),
    QuizQuestion(
      question: 'రోజూ ఎక్కువగా ఏం తాగాలి?',
      options: [
        PracticeOption(id: 'water', emoji: '💧', label: 'Water (నీళ్ళు)'),
        PracticeOption(id: 'soda', emoji: '🥤', label: 'Cola'),
      ],
      correctAnswer: 'water',
    ),
  ],
  'tel_achulu': [
    QuizQuestion(
      question: '"ఆ" తో మొదలయ్యే జంతువు ఏది?',
      options: [
        PracticeOption(id: 'cow', emoji: '🐮', label: 'ఆవు'),
        PracticeOption(id: 'ant', emoji: '🐜', label: 'చీమ'),
      ],
      correctAnswer: 'cow',
    ),
    QuizQuestion(
      question: '"ఇ" తో మొదలయ్యే పదం?',
      options: [
        PracticeOption(id: 'illu', emoji: '🏠', label: 'ఇల్లు'),
        PracticeOption(id: 'oda', emoji: '🚢', label: 'ఓడ'),
      ],
      correctAnswer: 'illu',
    ),
  ],
  'tel_hallulu': [
    QuizQuestion(
      question: '"క" తో మొదలయ్యే పువ్వు?',
      options: [
        PracticeOption(id: 'lotus', emoji: '🪷', label: 'కమలం'),
        PracticeOption(id: 'tree', emoji: '🌳', label: 'మర్రి'),
      ],
      correctAnswer: 'lotus',
    ),
    QuizQuestion(
      question: '"గ" తో మొదలయ్యే గంట ఏది?',
      options: [
        PracticeOption(id: 'bell', emoji: '🔔', label: 'గంట'),
        PracticeOption(id: 'slate', emoji: '📝', label: 'పలక'),
      ],
      correctAnswer: 'bell',
    ),
  ],
  'hin_swar': [
    QuizQuestion(
      question: 'अ అంటే ఏ పండు?',
      options: [
        PracticeOption(id: 'anar', emoji: '🍎', label: 'अनार (దానిమ్మ)'),
        PracticeOption(id: 'imlee', emoji: '🌿', label: 'इमली (చింత)'),
      ],
      correctAnswer: 'anar',
    ),
    QuizQuestion(
      question: 'उ అంటే ఏ పక్షి?',
      options: [
        PracticeOption(id: 'ullu', emoji: '🦉', label: 'उल्लू (గుడ్లగూబ)'),
        PracticeOption(id: 'aam', emoji: '🥭', label: 'आम (మామిడి)'),
      ],
      correctAnswer: 'ullu',
    ),
  ],
  'hin_basic_words': [
    QuizQuestion(
      question: 'ఇంటిని (Home) హిందీలో ఏమంటారు?',
      options: [
        PracticeOption(id: 'ghar', emoji: '🏠', label: 'घर (Ghar)'),
        PracticeOption(id: 'kitab', emoji: '📚', label: 'किताब (Kitab)'),
      ],
      correctAnswer: 'ghar',
    ),
    QuizQuestion(
      question: 'పువ్వును (Flower) హిందీలో ఏమంటారు?',
      options: [
        PracticeOption(id: 'phool', emoji: '🌸', label: 'फूल (Phool)'),
        PracticeOption(id: 'paani', emoji: '💧', label: 'पानी (Paani)'),
      ],
      correctAnswer: 'phool',
    ),
  ],
};

/// Returns up to 3 randomized questions for a topic's mini-quiz, always
/// keeping the primary question available when extra questions are absent.
List<QuizQuestion> buildMiniQuizFor(Topic topic, {Random? random}) {
  final pool = <QuizQuestion>[
    ...topic.allQuestions,
    ...(extraQuestionsByTopicId[topic.id] ?? const []),
  ];
  if (pool.length <= 1) return pool;

  final rng = random ?? Random();
  final shuffled = List<QuizQuestion>.from(pool)..shuffle(rng);
  return shuffled.take(3).toList();
}
