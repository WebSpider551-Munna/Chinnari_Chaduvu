import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../theme/app_theme.dart';
import 'new_topics_v12.dart';

/// All 5 subjects shown on the Subjects screen.
const List<SubjectInfo> appSubjects = [
  SubjectInfo(
    name: 'Maths',
    teluguName: 'గణితం',
    emoji: '🔢',
    color: AppColors.maths,
    lightBackground: Color(0xFFFFF1E6),
  ),
  SubjectInfo(
    name: 'English',
    teluguName: 'ఇంగ్లీష్',
    emoji: '🔤',
    color: AppColors.english,
    lightBackground: Color(0xFFE8F5FF),
  ),
  SubjectInfo(
    name: 'EVS',
    teluguName: 'పరిసరాల విజ్ఞానం',
    emoji: '🌿',
    color: AppColors.evs,
    lightBackground: Color(0xFFE9F8EB),
  ),
  SubjectInfo(
    name: 'Telugu',
    teluguName: 'తెలుగు',
    emoji: '🪔',
    color: AppColors.telugu,
    lightBackground: Color(0xFFFFF8DC),
  ),
  SubjectInfo(
    name: 'Hindi',
    teluguName: 'हिन्दी',
    emoji: '🌸',
    color: AppColors.hindi,
    lightBackground: Color(0xFFFDEBF2),
  ),
];

/// Topic catalog — add new Topic(...) entries here to expand the app easily!
/// Includes all 22 requested CBSE UKG/Class 1 topics plus 4 Telugu/Hindi starter topics.
const List<Topic> allTopics = [
  // ---------------------------------------------------------------------------
  // CLASS 1 MATHS (8 topics)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'c1_math_numbers_1_10',
    classLevel: ClassLevels.class1,
    subject: 'Maths',
    titleEn: 'Numbers 1–10',
    titleTe: 'సంఖ్యలు 1 నుండి 10',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🔢',
      accentColor: AppColors.maths,
      headerText: 'లెక్కిద్దాం — Count 1 to 10',
      items: [
        VisualItem(emoji: '1️⃣', label: '1', subLabel: 'ఒకటి'),
        VisualItem(emoji: '2️⃣', label: '2', subLabel: 'రెండు'),
        VisualItem(emoji: '3️⃣', label: '3', subLabel: 'మూడు'),
        VisualItem(emoji: '4️⃣', label: '4', subLabel: 'నాలుగు'),
        VisualItem(emoji: '5️⃣', label: '5', subLabel: 'ఐదు'),
        VisualItem(emoji: '6️⃣', label: '6', subLabel: 'ఆరు'),
        VisualItem(emoji: '7️⃣', label: '7', subLabel: 'ఏడు'),
        VisualItem(emoji: '8️⃣', label: '8', subLabel: 'ఎనిమిది'),
        VisualItem(emoji: '9️⃣', label: '9', subLabel: 'తొమ్మిది'),
        VisualItem(emoji: '🔟', label: '10', subLabel: 'పది'),
      ],
    ),
    explanationTe:
        'మనం వస్తువులను లెక్కించడానికి 1 నుండి 10 వరకు సంఖ్యలు వాడతాము.\nఒకటి, రెండు, మూడు అని వేళ్లతో లెక్కించి చూడండి.\nరెండు చేతులకు కలిపి 10 వేళ్లు ఉంటాయి!',
    explanationEn:
        'We use numbers 1 to 10 to count things. Together both hands have 10 fingers!',
    practiceQuestion: 'ఇక్కడ ఎన్ని ఆపిల్స్ ఉన్నాయి? (Count the apples)\n🍎 🍎 🍎 🍎 🍎',
    options: [
      PracticeOption(id: '3', emoji: '3️⃣', label: '3'),
      PracticeOption(id: '5', emoji: '5️⃣', label: '5'),
      PracticeOption(id: '7', emoji: '7️⃣', label: '7'),
    ],
    correctAnswer: '5',
    keywords: ['numbers', '1-10', 'count', 'counting', 'సంఖ్యలు', 'ఒకటి', 'రెండు', 'sankhyalu'],
  ),
  Topic(
    id: 'c1_math_numbers_11_20',
    classLevel: ClassLevels.class1,
    subject: 'Maths',
    titleEn: 'Numbers 11–20',
    titleTe: 'సంఖ్యలు 11 నుండి 20',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🎯',
      accentColor: AppColors.maths,
      headerText: '10 తర్వాత వచ్చే సంఖ్యలు',
      items: [
        VisualItem(emoji: '⭐', label: '11', subLabel: 'పదకొండు'),
        VisualItem(emoji: '⭐', label: '12', subLabel: 'పన్నెండు'),
        VisualItem(emoji: '⭐', label: '13', subLabel: 'పదమూడు'),
        VisualItem(emoji: '⭐', label: '14', subLabel: 'పద్నాలుగు'),
        VisualItem(emoji: '⭐', label: '15', subLabel: 'పదిహేను'),
        VisualItem(emoji: '🌟', label: '16', subLabel: 'పదహారు'),
        VisualItem(emoji: '🌟', label: '17', subLabel: 'పదిహేడు'),
        VisualItem(emoji: '🌟', label: '18', subLabel: 'పద్దెనిమిది'),
        VisualItem(emoji: '🌟', label: '19', subLabel: 'పందొమ్మిది'),
        VisualItem(emoji: '🏆', label: '20', subLabel: 'ఇరవై'),
      ],
    ),
    explanationTe:
        '10 కి 1 కలిపితే 11 వస్తుంది.\nఇలా 10 కి ఒక్కొక్కటి కలుపుతూ 11 నుండి 20 వరకు లెక్కిస్తాము.\n19 తర్వాత వచ్చే సంఖ్య 20 (ఇరవై)!',
    explanationEn:
        'Adding 1 to 10 makes 11. Keep counting one by one up to 20!',
    practiceQuestion: '14 తర్వాత ఏ సంఖ్య వస్తుంది? (Which number comes after 14?)',
    options: [
      PracticeOption(id: '13', emoji: '🔙', label: '13'),
      PracticeOption(id: '15', emoji: '⭐', label: '15'),
      PracticeOption(id: '18', emoji: '🌟', label: '18'),
    ],
    correctAnswer: '15',
    keywords: ['11-20', 'eleven', 'twenty', 'పదకొండు', 'ఇరవై', 'iravai'],
  ),
  Topic(
    id: 'c1_math_addition',
    classLevel: ClassLevels.class1,
    subject: 'Maths',
    titleEn: 'Addition',
    titleTe: 'కూడిక (+)',
    visualData: TopicVisualData(
      type: VisualType.equation,
      heroEmoji: '➕',
      accentColor: AppColors.maths,
      headerText: 'కలిపి లెక్కించడమే కూడిక!',
      equationLeft: '🍎🍎🍎\n3',
      equationOperator: '+',
      equationRight: '🍎🍎\n2',
      equationResult: '🍎🍎🍎🍎🍎\n5',
      items: [
        VisualItem(emoji: '➕', label: 'Plus', subLabel: 'కూడిక'),
      ],
      footerText: '3 + 2 = 5 (మూడు + రెండు = ఐదు)',
    ),
    explanationTe:
        'రెండు గుంపుల వస్తువులను కలిపి లెక్కించడమే కూడిక.\nఉదాహరణకు 3 ఆపిల్స్, 2 ఆపిల్స్ కలిపితే మొత్తం 5 ఆపిల్స్ అవుతాయి.\nకూడిక గుర్తు (+).',
    explanationEn:
        'Addition means putting groups together and counting the total. Its sign is +.',
    practiceQuestion: 'ఇవి కలిపి ఎన్ని? (2 + 2 = ?)\n🍓🍓  +  🍓🍓',
    options: [
      PracticeOption(id: '3', emoji: '3️⃣', label: '3'),
      PracticeOption(id: '4', emoji: '4️⃣', label: '4'),
      PracticeOption(id: '6', emoji: '6️⃣', label: '6'),
    ],
    correctAnswer: '4',
    keywords: ['addition', 'add', 'plus', 'sum', 'కూడిక', 'koodika', 'kalupadam'],
  ),
  Topic(
    id: 'c1_math_subtraction',
    classLevel: ClassLevels.class1,
    subject: 'Maths',
    titleEn: 'Subtraction',
    titleTe: 'తీసివేత (-)',
    visualData: TopicVisualData(
      type: VisualType.equation,
      heroEmoji: '➖',
      accentColor: AppColors.maths,
      headerText: 'కొన్ని తీసివేయడమే తీసివేత!',
      equationLeft: '🎈🎈🎈🎈🎈\n5',
      equationOperator: '−',
      equationRight: '🎈🎈\n2',
      equationResult: '🎈🎈🎈\n3',
      items: [
        VisualItem(emoji: '➖', label: 'Minus', subLabel: 'తీసివేత'),
      ],
      footerText: '5 − 2 = 3 (ఐదులో రెండు పోతే మూడు)',
    ),
    explanationTe:
        'ఉన్న వాటిలో నుండి కొన్ని తీసివేయడమే తీసివేత.\n5 బెలూన్లలో 2 బెలూన్లు ఎగిరిపోతే 3 మాత్రమే మిగులుతాయి.\nతీసివేత గుర్తు (−).',
    explanationEn:
        'Subtraction means taking some away to see how many are left. Its sign is −.',
    practiceQuestion: '4 మిఠాయిలలో 1 తింటే ఎన్ని మిగులుతాయి?\n🍬🍬🍬🍬  −  🍬',
    options: [
      PracticeOption(id: '2', emoji: '2️⃣', label: '2'),
      PracticeOption(id: '3', emoji: '3️⃣', label: '3'),
      PracticeOption(id: '5', emoji: '5️⃣', label: '5'),
    ],
    correctAnswer: '3',
    keywords: ['subtraction', 'subtract', 'minus', 'take away', 'తీసివేత', 'teesiveta'],
  ),
  Topic(
    id: 'c1_math_shapes',
    classLevel: ClassLevels.class1,
    subject: 'Maths',
    titleEn: 'Shapes',
    titleTe: 'ఆకారాలు',
    visualData: TopicVisualData(
      type: VisualType.shapes,
      heroEmoji: '🔷',
      accentColor: AppColors.maths,
      headerText: 'మన చుట్టూ ఉండే ఆకారాలు',
      items: [
        VisualItem(emoji: '⭕', label: 'Circle', subLabel: 'వృత్తం', shapeKey: 'circle', color: Color(0xFFFF5252)),
        VisualItem(emoji: '⬜', label: 'Square', subLabel: 'చతురస్రం', shapeKey: 'square', color: Color(0xFF448AFF)),
        VisualItem(emoji: '🔺', label: 'Triangle', subLabel: 'త్రిభుజం', shapeKey: 'triangle', color: Color(0xFF4CAF50)),
        VisualItem(emoji: '▭', label: 'Rectangle', subLabel: 'దీర్ఘచతురస్రం', shapeKey: 'rectangle', color: Color(0xFFFF9800)),
        VisualItem(emoji: '⭐', label: 'Star', subLabel: 'నక్షత్రం', shapeKey: 'star', color: Color(0xFFFFC107)),
        VisualItem(emoji: '💎', label: 'Diamond', subLabel: 'వజ్రం', shapeKey: 'diamond', color: Color(0xFFAB47BC)),
      ],
    ),
    explanationTe:
        'గుండ్రంగా ఉండేది వృత్తం, 4 సమాన భుజాలు ఉన్నది చతురస్రం.\n3 భుజాలు ఉన్నది త్రిభుజం — సమోసా లాగా!\nమన చుట్టూ ఉన్న వస్తువులన్నీ ఏదో ఒక ఆకారంలో ఉంటాయి.',
    explanationEn:
        'Circle is round, square has 4 equal sides, and triangle has 3 sides.',
    practiceQuestion: '3 భుజాలు ఉన్న ఆకారం ఏది? (Which shape has 3 sides?)',
    options: [
      PracticeOption(id: 'circle', emoji: '⭕', label: 'Circle', shapeKey: 'circle', color: Color(0xFFFF5252)),
      PracticeOption(id: 'triangle', emoji: '🔺', label: 'Triangle', shapeKey: 'triangle', color: Color(0xFF4CAF50)),
      PracticeOption(id: 'square', emoji: '⬜', label: 'Square', shapeKey: 'square', color: Color(0xFF448AFF)),
    ],
    correctAnswer: 'triangle',
    keywords: ['shape', 'shapes', 'circle', 'square', 'triangle', 'ఆకారాలు', 'aakaralu'],
  ),
  Topic(
    id: 'c1_math_big_small',
    classLevel: ClassLevels.class1,
    subject: 'Maths',
    titleEn: 'Big and Small',
    titleTe: 'పెద్దది - చిన్నది',
    visualData: TopicVisualData(
      type: VisualType.compare,
      heroEmoji: '🐘',
      accentColor: AppColors.maths,
      headerText: 'పరిమాణం పోల్చుదాం (Size)',
      items: [
        VisualItem(
          emoji: '🐘',
          label: 'Big (పెద్దది)',
          subLabel: 'ఏనుగు పెద్దది',
          color: Color(0xFFE3F2FD),
          emojiScale: 1.5,
        ),
        VisualItem(
          emoji: '🐭',
          label: 'Small (చిన్నది)',
          subLabel: 'ఎలుక చిన్నది',
          color: Color(0xFFFFF3E0),
          emojiScale: 0.78,
        ),
      ],
      footerText: 'పుచ్చకాయ పెద్దది 🍉  |  ద్రాక్ష చిన్నది 🍇',
    ),
    explanationTe:
        'ఏనుగు చాలా పెద్దదిగా ఉంటుంది, ఎలుక చిన్నదిగా ఉంటుంది.\nపుచ్చకాయ పెద్ద పండు, ద్రాక్ష చిన్న పండు.\nఇలా రెండు వస్తువులను చూసి పెద్దది, చిన్నది అని చెప్పవచ్చు.',
    explanationEn:
        'An elephant is big and a mouse is small. Comparing sizes helps us sort objects.',
    practiceQuestion: 'వీటిలో పెద్ద జంతువు ఏది? (Which one is BIG?)',
    options: [
      PracticeOption(id: 'ant', emoji: '🐜', label: 'Ant (చీమ)'),
      PracticeOption(id: 'elephant', emoji: '🐘', label: 'Elephant (ఏనుగు)'),
      PracticeOption(id: 'bee', emoji: '🐝', label: 'Bee (తేనెటీగ)'),
    ],
    correctAnswer: 'elephant',
    keywords: ['big', 'small', 'size', 'compare', 'పెద్దది', 'చిన్నది', 'pedda', 'chinna'],
  ),
  Topic(
    id: 'c1_math_before_after',
    classLevel: ClassLevels.class1,
    subject: 'Maths',
    titleEn: 'Before and After',
    titleTe: 'ముందు - తర్వాత',
    visualData: TopicVisualData(
      type: VisualType.sequence,
      heroEmoji: '↔️',
      accentColor: AppColors.maths,
      headerText: '5 కి ముందు మరియు తర్వాత',
      items: [
        VisualItem(emoji: '4️⃣', label: 'Before', subLabel: 'ముందు', color: Color(0xFFFFE0B2)),
        VisualItem(emoji: '5️⃣', label: 'Middle', subLabel: 'మధ్యలో', color: Color(0xFFFFCC02)),
        VisualItem(emoji: '6️⃣', label: 'After', subLabel: 'తర్వాత', color: Color(0xFFC8E6C9)),
      ],
      footerText: '1 ముందు ఉండదు, 2 ముందు 1, 2 తర్వాత 3!',
    ),
    explanationTe:
        'ఒక సంఖ్యకు ముందు వచ్చేది "ముందు సంఖ్య", పక్కనే తర్వాత వచ్చేది "తర్వాత సంఖ్య".\nఉదాహరణకు 5 కి ముందు 4, 5 తర్వాత 6 వస్తాయి.\nలైన్‌లో నిలబడినట్టే సంఖ్యలు వరుసగా ఉంటాయి!',
    explanationEn:
        'Before means the number just earlier (4 before 5). After means the next number (6 after 5).',
    practiceQuestion: '7 తర్వాత ఏ సంఖ్య వస్తుంది? (What comes AFTER 7?)',
    options: [
      PracticeOption(id: '6', emoji: '6️⃣', label: '6'),
      PracticeOption(id: '8', emoji: '8️⃣', label: '8'),
      PracticeOption(id: '9', emoji: '9️⃣', label: '9'),
    ],
    correctAnswer: '8',
    keywords: ['before', 'after', 'between', 'ముందు', 'తర్వాత', 'mundu', 'tarvata'],
  ),
  Topic(
    id: 'c1_math_more_less',
    classLevel: ClassLevels.class1,
    subject: 'Maths',
    titleEn: 'More and Less',
    titleTe: 'ఎక్కువ - తక్కువ',
    visualData: TopicVisualData(
      type: VisualType.compare,
      heroEmoji: '⚖️',
      accentColor: AppColors.maths,
      headerText: 'ఏవైపు ఎక్కువ ఉన్నాయి?',
      items: [
        VisualItem(
          emoji: '🍓🍓🍓\n🍓🍓',
          label: 'More (ఎక్కువ)',
          subLabel: '5 స్ట్రాబెర్రీలు',
          color: Color(0xFFE8F5E9),
        ),
        VisualItem(
          emoji: '🍓🍓',
          label: 'Less (తక్కువ)',
          subLabel: '2 స్ట్రాబెర్రీలు',
          color: Color(0xFFFFEBEE),
        ),
      ],
      footerText: '5 అనేది 2 కంటే ఎక్కువ!',
    ),
    explanationTe:
        'ఎక్కువ వస్తువులు ఉన్న గుంపును "ఎక్కువ" (More) అంటాము.\nకొన్ని మాత్రమే ఉన్న గుంపును "తక్కువ" (Less) అంటాము.\n5 స్ట్రాబెర్రీలు 2 స్ట్రాబెర్రీల కంటే ఎక్కువ.',
    explanationEn:
        'The group with a bigger count has MORE. The group with a smaller count has LESS.',
    practiceQuestion: 'ఏ బుట్టలో ఎక్కువ నక్షత్రాలు ఉన్నాయి? (Which has MORE?)',
    options: [
      PracticeOption(id: 'a', emoji: '⭐⭐', label: '2 stars'),
      PracticeOption(id: 'b', emoji: '⭐⭐⭐⭐⭐', label: '5 stars'),
      PracticeOption(id: 'c', emoji: '⭐', label: '1 star'),
    ],
    correctAnswer: 'b',
    keywords: ['more', 'less', 'many', 'few', 'ఎక్కువ', 'తక్కువ', 'ekkuva', 'takkuva'],
  ),

  // ---------------------------------------------------------------------------
  // UKG MATHS (2 topics)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'ukg_math_counting_1_20',
    classLevel: ClassLevels.ukg,
    subject: 'Maths',
    titleEn: 'Counting 1–20',
    titleTe: 'లెక్కింపు 1–20',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🧮',
      accentColor: AppColors.maths,
      headerText: 'సరదాగా 1–20 లెక్కిద్దాం!',
      items: [
        VisualItem(emoji: '1', label: 'ఒకటి', subLabel: 'One'),
        VisualItem(emoji: '2', label: 'రెండు', subLabel: 'Two'),
        VisualItem(emoji: '3', label: 'మూడు', subLabel: 'Three'),
        VisualItem(emoji: '4', label: 'నాలుగు', subLabel: 'Four'),
        VisualItem(emoji: '5', label: 'ఐదు', subLabel: 'Five'),
        VisualItem(emoji: '6', label: 'ఆరు', subLabel: 'Six'),
        VisualItem(emoji: '7', label: 'ఏడు', subLabel: 'Seven'),
        VisualItem(emoji: '8', label: 'ఎనిమిది', subLabel: 'Eight'),
        VisualItem(emoji: '9', label: 'తొమ్మిది', subLabel: 'Nine'),
        VisualItem(emoji: '10', label: 'పది', subLabel: 'Ten'),
        VisualItem(emoji: '15', label: 'పదిహేను', subLabel: 'Fifteen'),
        VisualItem(emoji: '20', label: 'ఇరవై', subLabel: 'Twenty'),
      ],
    ),
    explanationTe:
        'బొమ్మలు, పండ్లు, చాక్లెట్లు చూస్తూ 1 నుండి 20 వరకు లెక్కిద్దాం.\nప్రతి వస్తువును ఒక్కసారి మాత్రమే తాకి సంఖ్య చెప్పాలి.\nఇలా రోజు చేస్తే లెక్కింపు చాలా ఈజీ!',
    explanationEn:
        'Touch each object once as you count out loud from 1 up to 20.',
    practiceQuestion: 'ఇక్కడ ఎన్ని పువ్వులు ఉన్నాయి?\n🌸 🌸 🌸 🌸',
    options: [
      PracticeOption(id: '2', emoji: '2️⃣', label: '2'),
      PracticeOption(id: '4', emoji: '4️⃣', label: '4'),
      PracticeOption(id: '6', emoji: '6️⃣', label: '6'),
    ],
    correctAnswer: '4',
    keywords: ['counting', 'count', '1-20', 'numbers', 'లెక్కింపు', 'lekkimpu'],
  ),
  Topic(
    id: 'ukg_math_colours_shapes',
    classLevel: ClassLevels.ukg,
    subject: 'Maths',
    titleEn: 'Colours and Shapes',
    titleTe: 'రంగులు - ఆకారాలు',
    visualData: TopicVisualData(
      type: VisualType.swatches,
      heroEmoji: '🎨',
      accentColor: AppColors.maths,
      headerText: 'అందమైన రంగులు (Colours)',
      items: [
        VisualItem(emoji: '🍎', label: 'Red', subLabel: 'ఎరుపు', color: Color(0xFFE53935)),
        VisualItem(emoji: '💧', label: 'Blue', subLabel: 'నీలం', color: Color(0xFF1E88E5)),
        VisualItem(emoji: '🌻', label: 'Yellow', subLabel: 'పసుపు', color: Color(0xFFFDD835)),
        VisualItem(emoji: '🍃', label: 'Green', subLabel: 'ఆకుపచ్చ', color: Color(0xFF43A047)),
        VisualItem(emoji: '🍊', label: 'Orange', subLabel: 'నారింజ', color: Color(0xFFFB8C00)),
        VisualItem(emoji: '🍇', label: 'Purple', subLabel: 'ఊదా', color: Color(0xFF8E24AA)),
      ],
      footerText: 'ఆకారాలు: ⭕ Circle  ⬜ Square  🔺 Triangle',
    ),
    explanationTe:
        'ఆపిల్ ఎరుపు రంగులో, ఆకు ఆకుపచ్చ రంగులో, సూర్యుడు పసుపు రంగులో ఉంటాయి.\nబంతి గుండ్రంగా (వృత్తం), పుస్తకం నాలుగు మూలలతో ఉంటుంది.\nమన ప్రపంచం రంగురంగుల ఆకారాలతో నిండి ఉంది!',
    explanationEn:
        'Apples are red, leaves are green, and the sun is yellow. Objects also have fun shapes!',
    practiceQuestion: 'ఆకు ఏ రంగులో ఉంటుంది? (What colour is a leaf?)',
    options: [
      PracticeOption(id: 'green', emoji: '🍃', label: 'Green (ఆకుపచ్చ)', color: Color(0xFF43A047)),
      PracticeOption(id: 'blue', emoji: '💧', label: 'Blue (నీలం)', color: Color(0xFF1E88E5)),
      PracticeOption(id: 'red', emoji: '🍎', label: 'Red (ఎరుపు)', color: Color(0xFFE53935)),
    ],
    correctAnswer: 'green',
    keywords: ['colour', 'colours', 'color', 'colors', 'shapes', 'రంగులు', 'rangulu'],
  ),

  // ---------------------------------------------------------------------------
  // CLASS 1 ENGLISH (5 topics)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'c1_eng_az_words',
    classLevel: ClassLevels.class1,
    subject: 'English',
    titleEn: 'A–Z Words',
    titleTe: 'A నుండి Z పదాలు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🔤',
      accentColor: AppColors.english,
      headerText: 'అక్షరం తో పదం నేర్చుకుందాం',
      items: [
        VisualItem(emoji: '🍎', label: 'A', subLabel: 'Apple'),
        VisualItem(emoji: '⚽', label: 'B', subLabel: 'Ball'),
        VisualItem(emoji: '🐱', label: 'C', subLabel: 'Cat'),
        VisualItem(emoji: '🐶', label: 'D', subLabel: 'Dog'),
        VisualItem(emoji: '🐘', label: 'E', subLabel: 'Elephant'),
        VisualItem(emoji: '🐟', label: 'F', subLabel: 'Fish'),
        VisualItem(emoji: '🍇', label: 'G', subLabel: 'Grapes'),
        VisualItem(emoji: '🏠', label: 'H', subLabel: 'House'),
        VisualItem(emoji: '🥭', label: 'M', subLabel: 'Mango'),
        VisualItem(emoji: '☀️', label: 'S', subLabel: 'Sun'),
        VisualItem(emoji: '🌳', label: 'T', subLabel: 'Tree'),
        VisualItem(emoji: '🦓', label: 'Z', subLabel: 'Zebra'),
      ],
    ),
    explanationTe:
        'ఇంగ్లీష్‌లో 26 అక్షరాలు ఉన్నాయి (A నుండి Z వరకు).\nప్రతి అక్షరంతో ఒక మంచి పదం గుర్తుపెట్టుకుందాం — A for Apple, B for Ball, C for Cat.\nబొమ్మ చూస్తూ చెబితే పదాలు త్వరగా వస్తాయి!',
    explanationEn:
        'English has 26 letters from A to Z. Linking each letter to a picture word makes it easy.',
    practiceQuestion: 'B తో మొదలయ్యే పదం ఏది? (B is for...?)',
    options: [
      PracticeOption(id: 'ball', emoji: '⚽', label: 'Ball'),
      PracticeOption(id: 'cat', emoji: '🐱', label: 'Cat'),
      PracticeOption(id: 'sun', emoji: '☀️', label: 'Sun'),
    ],
    correctAnswer: 'ball',
    keywords: ['a-z', 'alphabet', 'words', 'apple', 'ball', 'ఇంగ్లీష్', 'abcd'],
  ),
  Topic(
    id: 'c1_eng_vowels',
    classLevel: ClassLevels.class1,
    subject: 'English',
    titleEn: 'Vowels (a, e, i, o, u)',
    titleTe: 'అచ్చులు (a, e, i, o, u)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🎵',
      accentColor: AppColors.english,
      headerText: '5 మంత్ర అక్షరాలు — Vowels!',
      items: [
        VisualItem(emoji: '🍎', label: 'A', subLabel: 'Apple', color: Color(0xFFFFEBEE)),
        VisualItem(emoji: '🥚', label: 'E', subLabel: 'Egg', color: Color(0xFFFFF8E1)),
        VisualItem(emoji: '🍦', label: 'I', subLabel: 'Ice cream', color: Color(0xFFE3F2FD)),
        VisualItem(emoji: '🍊', label: 'O', subLabel: 'Orange', color: Color(0xFFFFF3E0)),
        VisualItem(emoji: '☂️', label: 'U', subLabel: 'Umbrella', color: Color(0xFFF3E5F5)),
      ],
    ),
    explanationTe:
        'ఇంగ్లీష్‌లో 5 ప్రత్యేక అక్షరాలు ఉన్నాయి: a, e, i, o, u. వీటిని Vowels (అచ్చులు) అంటారు.\nదాదాపు ప్రతి పదంలో వీటిలో ఒక అక్షరం తప్పకుండా ఉంటుంది.\nమన చేతి 5 వేళ్లలా ఈ 5 అక్షరాలు గుర్తుపెట్టుకోండి!',
    explanationEn:
        'There are 5 vowels in English: a, e, i, o, u. Almost every word has at least one vowel.',
    practiceQuestion: 'వీటిలో Vowel (అచ్చు) అక్షరం ఏది?',
    options: [
      PracticeOption(id: 'b', emoji: '🅱️', label: 'B'),
      PracticeOption(id: 'e', emoji: '🥚', label: 'E'),
      PracticeOption(id: 'k', emoji: '🔑', label: 'K'),
    ],
    correctAnswer: 'e',
    keywords: ['vowel', 'vowels', 'aeiou', 'a e i o u', 'అచ్చులు'],
  ),
  Topic(
    id: 'c1_eng_3_letter_words',
    classLevel: ClassLevels.class1,
    subject: 'English',
    titleEn: '3-Letter Words',
    titleTe: '3 అక్షరాల పదాలు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🧩',
      accentColor: AppColors.english,
      headerText: 'మూడు అక్షరాలు కలిపి చదువుదాం',
      items: [
        VisualItem(emoji: '🐱', label: 'CAT', subLabel: 'C - A - T'),
        VisualItem(emoji: '🐶', label: 'DOG', subLabel: 'D - O - G'),
        VisualItem(emoji: '☀️', label: 'SUN', subLabel: 'S - U - N'),
        VisualItem(emoji: '🦇', label: 'BAT', subLabel: 'B - A - T'),
        VisualItem(emoji: '🚌', label: 'BUS', subLabel: 'B - U - S'),
        VisualItem(emoji: '🖊️', label: 'PEN', subLabel: 'P - E - N'),
      ],
    ),
    explanationTe:
        'మూడు అక్షరాలను శబ్దంతో కలిపి చదివితే చిన్న పదాలు తయారవుతాయి.\nC + A + T = CAT (పిల్లి), D + O + G = DOG (కుక్క).\nఇవి చదవడం నేర్చుకుంటే ఇంగ్లీష్ చాలా సులభం!',
    explanationEn:
        'Blend three letter sounds together to read short words like CAT, DOG, and SUN.',
    practiceQuestion: 'పిల్లిని ఇంగ్లీష్‌లో ఏమంటారు? (C - A - ?)',
    options: [
      PracticeOption(id: 'cat', emoji: '🐱', label: 'CAT'),
      PracticeOption(id: 'sun', emoji: '☀️', label: 'SUN'),
      PracticeOption(id: 'bus', emoji: '🚌', label: 'BUS'),
    ],
    correctAnswer: 'cat',
    keywords: ['3 letter', 'three letter', 'cvc', 'cat', 'dog', 'sun', 'words'],
  ),
  Topic(
    id: 'c1_eng_opposites',
    classLevel: ClassLevels.class1,
    subject: 'English',
    titleEn: 'Opposites',
    titleTe: 'వ్యతిరేక పదాలు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🔄',
      accentColor: AppColors.english,
      headerText: 'ఒకదానికి ఒకటి వ్యతిరేకం!',
      items: [
        VisualItem(emoji: '☀️', label: 'Day (పగలు)', subLabel: '↔ Night (రాత్రి) 🌙'),
        VisualItem(emoji: '🔥', label: 'Hot (వేడి)', subLabel: '↔ Cold (చల్ల) 🧊'),
        VisualItem(emoji: '😊', label: 'Happy (సంతోషం)', subLabel: '↔ Sad (బాధ) 😢'),
        VisualItem(emoji: '⬆️', label: 'Up (పైన)', subLabel: '↔ Down (కింద) ⬇️'),
        VisualItem(emoji: '🐘', label: 'Big (పెద్ద)', subLabel: '↔ Small (చిన్న) 🐭'),
        VisualItem(emoji: '🐇', label: 'Fast (వేగం)', subLabel: '↔ Slow (నెమ్మది) 🐢'),
      ],
    ),
    explanationTe:
        'పూర్తిగా వేరుగా ఉన్న జంట పదాలను వ్యతిరేక పదాలు (Opposites) అంటారు.\nపగలుకు వ్యతిరేకం రాత్రి, వేడికి వ్యతిరేకం చల్ల.\nసంతోషంగా ఉన్నప్పుడు Happy, బాధగా ఉన్నప్పుడు Sad!',
    explanationEn:
        'Opposites are pairs with completely different meanings like Hot/Cold and Day/Night.',
    practiceQuestion: 'Hot (వేడి) కి వ్యతిరేక పదం ఏది?',
    options: [
      PracticeOption(id: 'cold', emoji: '🧊', label: 'Cold (చల్ల)'),
      PracticeOption(id: 'sun', emoji: '☀️', label: 'Sun (సూర్యుడు)'),
      PracticeOption(id: 'big', emoji: '🐘', label: 'Big (పెద్ద)'),
    ],
    correctAnswer: 'cold',
    keywords: ['opposite', 'opposites', 'hot', 'cold', 'day', 'night', 'వ్యతిరేక'],
  ),
  Topic(
    id: 'c1_eng_this_that',
    classLevel: ClassLevels.class1,
    subject: 'English',
    titleEn: 'This and That',
    titleTe: 'ఇది (This) - అది (That)',
    visualData: TopicVisualData(
      type: VisualType.pointer,
      heroEmoji: '👉',
      accentColor: AppColors.english,
      headerText: 'దగ్గర ఉంటే THIS — దూరం ఉంటే THAT',
      items: [
        VisualItem(
          emoji: '👇 🍎',
          label: 'THIS is an apple',
          subLabel: 'దగ్గరగా ఉంది (Near)',
          color: Color(0xFFE3F2FD),
        ),
        VisualItem(
          emoji: '👉 · · · ⭐',
          label: 'THAT is a star',
          subLabel: 'దూరంగా ఉంది (Far)',
          color: Color(0xFFF3E5F5),
        ),
      ],
      footerText: 'దగ్గర: This is my bag 🎒  |  దూరం: That is a tree 🌳',
    ),
    explanationTe:
        'మనకు దగ్గరగా ఉన్న ఒక వస్తువును చూపించేటప్పుడు "This" (ఇది) అంటాము.\nమనకు దూరంగా ఉన్న ఒక వస్తువును చూపించేటప్పుడు "That" (అది) అంటాము.\nచెయ్యి దగ్గర: This, ఆకాశంలో చందమామ: That!',
    explanationEn:
        'Use THIS for one thing near you. Use THAT for one thing far away.',
    practiceQuestion: 'ఆకాశంలో దూరంగా ఉన్న చందమామ కోసం ఏం చెబుతాం?\n🌙 (Far away)',
    options: [
      PracticeOption(id: 'this', emoji: '👇', label: 'This is the moon'),
      PracticeOption(id: 'that', emoji: '👉', label: 'That is the moon'),
    ],
    correctAnswer: 'that',
    keywords: ['this', 'that', 'near', 'far', 'ఇది', 'అది'],
  ),

  // ---------------------------------------------------------------------------
  // UKG ENGLISH (2 topics)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'ukg_eng_capital_az',
    classLevel: ClassLevels.ukg,
    subject: 'English',
    titleEn: 'Capital A–Z',
    titleTe: 'పెద్ద అక్షరాలు A–Z',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🔠',
      accentColor: AppColors.english,
      headerText: 'పెద్ద అక్షరాలు (Uppercase)',
      items: [
        VisualItem(emoji: 'A', label: 'B', subLabel: 'C'),
        VisualItem(emoji: 'D', label: 'E', subLabel: 'F'),
        VisualItem(emoji: 'G', label: 'H', subLabel: 'I'),
        VisualItem(emoji: 'J', label: 'K', subLabel: 'L'),
        VisualItem(emoji: 'M', label: 'N', subLabel: 'O'),
        VisualItem(emoji: 'P', label: 'Q', subLabel: 'R'),
        VisualItem(emoji: 'S', label: 'T', subLabel: 'U'),
        VisualItem(emoji: 'V', label: 'W', subLabel: 'X'),
        VisualItem(emoji: 'Y', label: 'Z', subLabel: '26!'),
      ],
    ),
    explanationTe:
        'ఇవి పెద్ద ఇంగ్లీష్ అక్షరాలు (Capital Letters) — A నుండి Z వరకు మొత్తం 26.\nమన పేరు మొదట్లో ఎప్పుడూ పెద్ద అక్షరం రాస్తాము.\nపాటలా పాడుకుంటూ A నుండి Z నేర్చుకుందాం!',
    explanationEn:
        'Capital letters A to Z are uppercase. We start our names and sentences with them.',
    practiceQuestion: 'వీటిలో Capital (పెద్ద) అక్షరం ఏది?',
    options: [
      PracticeOption(id: 'm', emoji: 'Ⓜ️', label: 'M'),
      PracticeOption(id: 'a_small', emoji: '🔹', label: 'a'),
      PracticeOption(id: 'b_small', emoji: '🔹', label: 'b'),
    ],
    correctAnswer: 'm',
    keywords: ['capital', 'uppercase', 'a-z', 'abcd', 'పెద్ద అక్షరాలు'],
  ),
  Topic(
    id: 'ukg_eng_small_az',
    classLevel: ClassLevels.ukg,
    subject: 'English',
    titleEn: 'Small a–z',
    titleTe: 'చిన్న అక్షరాలు a–z',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🔡',
      accentColor: AppColors.english,
      headerText: 'చిన్న అక్షరాలు (Lowercase)',
      items: [
        VisualItem(emoji: 'a', label: 'b', subLabel: 'c'),
        VisualItem(emoji: 'd', label: 'e', subLabel: 'f'),
        VisualItem(emoji: 'g', label: 'h', subLabel: 'i'),
        VisualItem(emoji: 'j', label: 'k', subLabel: 'l'),
        VisualItem(emoji: 'm', label: 'n', subLabel: 'o'),
        VisualItem(emoji: 'p', label: 'q', subLabel: 'r'),
        VisualItem(emoji: 's', label: 't', subLabel: 'u'),
        VisualItem(emoji: 'v', label: 'w', subLabel: 'x'),
        VisualItem(emoji: 'y', label: 'z', subLabel: '26!'),
      ],
    ),
    explanationTe:
        'ఇవి చిన్న ఇంగ్లీష్ అక్షరాలు (Small Letters) — a నుండి z వరకు మొత్తం 26.\nకథ పుస్తకాలలో ఎక్కువగా చిన్న అక్షరాలే ఉంటాయి.\nప్రతి పెద్ద అక్షరానికి ఒక చిన్న స్నేహితుడు ఉంటాడు: A-a, B-b!',
    explanationEn:
        'Small letters a to z are lowercase. Most words in storybooks use small letters.',
    practiceQuestion: 'పెద్ద అక్షరం "D" కి చిన్న అక్షరం ఏది?',
    options: [
      PracticeOption(id: 'b', emoji: '🔤', label: 'b'),
      PracticeOption(id: 'd', emoji: '⭐', label: 'd'),
      PracticeOption(id: 'p', emoji: '🔤', label: 'p'),
    ],
    correctAnswer: 'd',
    keywords: ['small', 'lowercase', 'a-z', 'చిన్న అక్షరాలు'],
  ),

  // ---------------------------------------------------------------------------
  // EVS (5 topics — shared across UKG & Class 1)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'evs_my_body',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'My Body',
    titleTe: 'నా శరీర భాగాలు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🧒',
      accentColor: AppColors.evs,
      headerText: 'మన అద్భుతమైన శరీరం!',
      items: [
        VisualItem(emoji: '👀', label: 'Eyes', subLabel: 'కళ్ళు (చూస్తాం)'),
        VisualItem(emoji: '👂', label: 'Ears', subLabel: 'చెవులు (వింటాం)'),
        VisualItem(emoji: '👃', label: 'Nose', subLabel: 'ముక్కు (వాసన)'),
        VisualItem(emoji: '👄', label: 'Mouth', subLabel: 'నోరు (మాట/రుచి)'),
        VisualItem(emoji: '✋', label: 'Hands', subLabel: 'చేతులు (పని)'),
        VisualItem(emoji: '🦶', label: 'Feet', subLabel: 'కాళ్ళు (నడక)'),
      ],
    ),
    explanationTe:
        'మనం కళ్ళతో చూస్తాము, చెవులతో వింటాము, ముక్కుతో వాసన పీలుస్తాము.\nచేతులతో తింటాము, రాస్తాము; కాళ్ళతో నడుస్తాము, ఆడుతాము.\nమన శరీరాన్ని రోజూ శుభ్రంగా ఉంచుకోవాలి!',
    explanationEn:
        'We see with eyes, hear with ears, smell with nose, hold with hands, and walk with feet.',
    practiceQuestion: 'మనం దేనితో వింటాము? (What do we hear with?)',
    options: [
      PracticeOption(id: 'eyes', emoji: '👀', label: 'Eyes (కళ్ళు)'),
      PracticeOption(id: 'ears', emoji: '👂', label: 'Ears (చెవులు)'),
      PracticeOption(id: 'nose', emoji: '👃', label: 'Nose (ముక్కు)'),
    ],
    correctAnswer: 'ears',
    keywords: ['body', 'eyes', 'ears', 'nose', 'hands', 'legs', 'శరీరం', 'కళ్ళు', 'చెవులు'],
  ),
  Topic(
    id: 'evs_fruits',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'Fruits',
    titleTe: 'పండ్లు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🍎',
      accentColor: AppColors.evs,
      headerText: 'రుచికరమైన, ఆరోగ్యకరమైన పండ్లు',
      items: [
        VisualItem(emoji: '🍎', label: 'Apple', subLabel: 'ఆపిల్'),
        VisualItem(emoji: '🍌', label: 'Banana', subLabel: 'అరటిపండు'),
        VisualItem(emoji: '🥭', label: 'Mango', subLabel: 'మామిడిపండు'),
        VisualItem(emoji: '🍇', label: 'Grapes', subLabel: 'ద్రాక్ష'),
        VisualItem(emoji: '🍊', label: 'Orange', subLabel: 'నారింజ'),
        VisualItem(emoji: '🍉', label: 'Watermelon', subLabel: 'పుచ్చకాయ'),
      ],
    ),
    explanationTe:
        'పండ్లు తినడం వల్ల మనకు బలం, ఆరోగ్యం వస్తాయి.\nమామిడిపండును పండ్ల రాజు అంటారు!\nరోజు కనీసం ఒక పండు తప్పకుండా తినాలి.',
    explanationEn:
        'Fruits keep us strong and healthy. Mango is called the king of fruits!',
    practiceQuestion: 'పండ్ల రాజు ఏది? (Which is the king of fruits?)',
    options: [
      PracticeOption(id: 'mango', emoji: '🥭', label: 'Mango (మామిడి)'),
      PracticeOption(id: 'grapes', emoji: '🍇', label: 'Grapes (ద్రాక్ష)'),
      PracticeOption(id: 'banana', emoji: '🍌', label: 'Banana (అరటి)'),
    ],
    correctAnswer: 'mango',
    keywords: ['fruit', 'fruits', 'apple', 'mango', 'banana', 'పండ్లు', 'pandlu'],
  ),
  Topic(
    id: 'evs_vegetables',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'Vegetables',
    titleTe: 'కూరగాయలు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🥕',
      accentColor: AppColors.evs,
      headerText: 'బలాన్నిచ్చే కూరగాయలు!',
      items: [
        VisualItem(emoji: '🥕', label: 'Carrot', subLabel: 'క్యారెట్'),
        VisualItem(emoji: '🍅', label: 'Tomato', subLabel: 'టమాట'),
        VisualItem(emoji: '🥔', label: 'Potato', subLabel: 'బంగాళాదుంప'),
        VisualItem(emoji: '🧅', label: 'Onion', subLabel: 'ఉల్లిపాయ'),
        VisualItem(emoji: '🥦', label: 'Broccoli', subLabel: 'బ్రోకలీ'),
        VisualItem(emoji: '🍆', label: 'Brinjal', subLabel: 'వంకాయ'),
      ],
    ),
    explanationTe:
        'కూరగాయలు తింటే మనం బాగా ఎత్తుగా, బలంగా పెరుగుతాము.\nక్యారెట్ తింటే మన కళ్ళు మెరిసిపోతాయి!\nరోజూ ఆకుకూరలు, కూరగాయలు ఇష్టంగా తినాలి.',
    explanationEn:
        'Vegetables help us grow tall and strong. Carrots are great for our eyes!',
    practiceQuestion: 'కుందేలు ఇష్టంగా తినే ఆరెంజ్ కూరగాయ ఏది?',
    options: [
      PracticeOption(id: 'carrot', emoji: '🥕', label: 'Carrot (క్యారెట్)'),
      PracticeOption(id: 'onion', emoji: '🧅', label: 'Onion (ఉల్లిపాయ)'),
      PracticeOption(id: 'brinjal', emoji: '🍆', label: 'Brinjal (వంకాయ)'),
    ],
    correctAnswer: 'carrot',
    keywords: ['vegetable', 'vegetables', 'carrot', 'tomato', 'potato', 'కూరగాయలు', 'kooragayalu'],
  ),
  Topic(
    id: 'evs_animals',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'Animals',
    titleTe: 'జంతువులు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🦁',
      accentColor: AppColors.evs,
      headerText: 'పెంపుడు & అడవి జంతువులు',
      items: [
        VisualItem(emoji: '🐶', label: 'Dog', subLabel: 'కుక్క (పెంపుడు)'),
        VisualItem(emoji: '🐱', label: 'Cat', subLabel: 'పిల్లి (పెంపుడు)'),
        VisualItem(emoji: '🐮', label: 'Cow', subLabel: 'ఆవు (పాలు ఇస్తుంది)'),
        VisualItem(emoji: '🦁', label: 'Lion', subLabel: 'సింహం (అడవి)'),
        VisualItem(emoji: '🐘', label: 'Elephant', subLabel: 'ఏనుగు (అడవి)'),
        VisualItem(emoji: '🐒', label: 'Monkey', subLabel: 'కోతి (చెట్లు)'),
      ],
    ),
    explanationTe:
        'కుక్క, పిల్లి, ఆవు లాంటివి మన ఇళ్ల దగ్గర ఉండే పెంపుడు జంతువులు.\nసింహం, ఏనుగు లాంటివి అడవిలో ఉంటాయి.\nసింహాన్ని అడవికి రాజు అంటారు!',
    explanationEn:
        'Dogs, cats, and cows live near us as domestic animals. Lions and elephants live in the wild.',
    practiceQuestion: 'మనకు పాలు ఇచ్చే జంతువు ఏది? (Gives us milk)',
    options: [
      PracticeOption(id: 'cow', emoji: '🐮', label: 'Cow (ఆవు)'),
      PracticeOption(id: 'lion', emoji: '🦁', label: 'Lion (సింహం)'),
      PracticeOption(id: 'monkey', emoji: '🐒', label: 'Monkey (కోతి)'),
    ],
    correctAnswer: 'cow',
    keywords: ['animal', 'animals', 'lion', 'dog', 'cow', 'cat', 'జంతువులు', 'jantuvulu'],
  ),
  Topic(
    id: 'evs_good_habits',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'Good Habits',
    titleTe: 'మంచి అలవాట్లు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🌟',
      accentColor: AppColors.evs,
      headerText: 'రోజూ పాటించాల్సిన మంచి అలవాట్లు',
      items: [
        VisualItem(emoji: '🪥', label: 'Brush Twice', subLabel: 'పళ్ళు తోమడం'),
        VisualItem(emoji: '🧼', label: 'Wash Hands', subLabel: 'చేతులు కడగడం'),
        VisualItem(emoji: '🙏', label: 'Say Please', subLabel: 'పెద్దలకు గౌరవం'),
        VisualItem(emoji: '📚', label: 'Study Daily', subLabel: 'రోజూ చదవడం'),
        VisualItem(emoji: '💧', label: 'Drink Water', subLabel: 'నీళ్ళు తాగడం'),
        VisualItem(emoji: '😴', label: 'Sleep Early', subLabel: 'త్వరగా నిద్ర'),
      ],
    ),
    explanationTe:
        'రోజూ ఉదయం, రాత్రి పళ్ళు తోముకోవాలి, తినే ముందు చేతులు కడుక్కోవాలి.\nపెద్దలతో మర్యాదగా మాట్లాడాలి, అందరికీ సహాయం చేయాలి.\nమంచి అలవాట్లు ఉన్న పిల్లలే సూపర్ హీరోస్!',
    explanationEn:
        'Brush twice a day, wash hands before eating, be polite, and sleep early.',
    practiceQuestion: 'తినే ముందు మనం ఏం చేయాలి?',
    options: [
      PracticeOption(id: 'wash', emoji: '🧼', label: 'Wash hands (చేతులు కడగాలి)'),
      PracticeOption(id: 'jump', emoji: '🤸', label: 'Run away'),
      PracticeOption(id: 'sleep', emoji: '😴', label: 'Go to sleep'),
    ],
    correctAnswer: 'wash',
    keywords: ['habit', 'habits', 'good', 'brush', 'wash', 'మంచి అలవాట్లు', 'alavatlu'],
  ),

  // ---------------------------------------------------------------------------
  // TELUGU STARTER TOPICS (2 topics — shared across UKG & Class 1)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'tel_achulu',
    classLevel: ClassLevels.both,
    subject: 'Telugu',
    titleEn: 'Telugu Vowels (అచ్చులు)',
    titleTe: 'అచ్చులు (అ – అః)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🪔',
      accentColor: AppColors.telugu,
      headerText: 'తెలుగు అచ్చులు నేర్చుకుందాం',
      items: [
        VisualItem(emoji: 'అ', label: 'అమ్మ', subLabel: 'Amma'),
        VisualItem(emoji: 'ఆ', label: 'ఆవు', subLabel: 'Aavu'),
        VisualItem(emoji: 'ఇ', label: 'ఇల్లు', subLabel: 'Illu'),
        VisualItem(emoji: 'ఈ', label: 'ఈగ', subLabel: 'Eega'),
        VisualItem(emoji: 'ఉ', label: 'ఉడుత', subLabel: 'Uduta'),
        VisualItem(emoji: 'ఊ', label: 'ఊయల', subLabel: 'Ooyala'),
        VisualItem(emoji: 'ఎ', label: 'ఎలుక', subLabel: 'Eluka'),
        VisualItem(emoji: 'ఏ', label: 'ఏనుగు', subLabel: 'Enugu'),
        VisualItem(emoji: 'ఒ', label: 'ఒంటె', subLabel: 'Onte'),
        VisualItem(emoji: 'ఓ', label: 'ఓడ', subLabel: 'Oda'),
      ],
    ),
    explanationTe:
        'తెలుగు అక్షరాలలో మొదటి గుంపును "అచ్చులు" అంటారు.\nఅ – అమ్మ, ఆ – ఆవు, ఇ – ఇల్లు అని పాటలా చదువుదాం.\nతెలుగు మన తియ్యని మాతృభాష!',
    explanationEn:
        'Achulu are the Telugu vowels starting with అ (Amma) and ఆ (Aavu).',
    practiceQuestion: '"అ" తో మొదలయ్యే పదం ఏది?',
    options: [
      PracticeOption(id: 'amma', emoji: '👩', label: 'అమ్మ'),
      PracticeOption(id: 'illu', emoji: '🏠', label: 'ఇల్లు'),
      PracticeOption(id: 'enugu', emoji: '🐘', label: 'ఏనుగు'),
    ],
    correctAnswer: 'amma',
    keywords: ['telugu', 'achulu', 'amma', 'అచ్చులు', 'తెలుగు', 'వర్ణమాల'],
  ),
  Topic(
    id: 'tel_hallulu',
    classLevel: ClassLevels.both,
    subject: 'Telugu',
    titleEn: 'Telugu Consonants (హల్లులు)',
    titleTe: 'హల్లులు (క – మ)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🪷',
      accentColor: AppColors.telugu,
      headerText: 'ముఖ్యమైన హల్లుల పదాలు',
      items: [
        VisualItem(emoji: 'క', label: 'కమలం', subLabel: '🪷 Lotus'),
        VisualItem(emoji: 'గ', label: 'గంట', subLabel: '🔔 Bell'),
        VisualItem(emoji: 'చ', label: 'చందమామ', subLabel: '🌙 Moon'),
        VisualItem(emoji: 'త', label: 'తల', subLabel: '🙂 Head'),
        VisualItem(emoji: 'ప', label: 'పలక', subLabel: '📝 Slate'),
        VisualItem(emoji: 'మ', label: 'మర్రి', subLabel: '🌳 Tree'),
      ],
    ),
    explanationTe:
        'అచ్చుల తర్వాత వచ్చే అక్షరాలను "హల్లులు" అంటారు.\nక తో కమలం, గ తో గంట, చ తో చందమామ.\nచిన్న చిన్న పదాలు చదివితే తెలుగు చాలా బాగా వస్తుంది!',
    explanationEn:
        'Hallulu are Telugu consonants such as క (Kamalam - lotus) and చ (Chandamama - moon).',
    practiceQuestion: '"చ" తో మొదలయ్యే రాత్రి వెలుగు ఏది?',
    options: [
      PracticeOption(id: 'moon', emoji: '🌙', label: 'చందమామ'),
      PracticeOption(id: 'bell', emoji: '🔔', label: 'గంట'),
      PracticeOption(id: 'lotus', emoji: '🪷', label: 'కమలం'),
    ],
    correctAnswer: 'moon',
    keywords: ['hallulu', 'ka', 'kamalam', 'హల్లులు', 'కమలం', 'తెలుగు పదాలు'],
  ),

  // ---------------------------------------------------------------------------
  // HINDI STARTER TOPICS (2 topics — shared across UKG & Class 1)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'hin_swar',
    classLevel: ClassLevels.both,
    subject: 'Hindi',
    titleEn: 'Hindi Vowels (स्वर)',
    titleTe: 'హిందీ అచ్చులు (स्वर अ – ऊ)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🌸',
      accentColor: AppColors.hindi,
      headerText: 'हिन्दी स्वर — అర్థం తెలుగులో',
      items: [
        VisualItem(emoji: 'अ', label: 'अनार', subLabel: 'దానిమ్మ'),
        VisualItem(emoji: 'आ', label: 'आम', subLabel: 'మామిడి'),
        VisualItem(emoji: 'इ', label: 'इमली', subLabel: 'చింతపండు'),
        VisualItem(emoji: 'ई', label: 'ईख', subLabel: 'చెరకు'),
        VisualItem(emoji: 'उ', label: 'उल्लू', subLabel: 'గుడ్లగూబ'),
        VisualItem(emoji: 'ऊ', label: 'ऊन', subLabel: 'ఉన్ని'),
      ],
    ),
    explanationTe:
        'హిందీలో అచ్చులను "స్వర్" (स्वर) అంటారు.\nअ అంటే దానిమ్మ (अनार), आ అంటే మామిడిపండు (आम).\nతెలుగు అచ్చుల్లాగే వీటిని సులభంగా గుర్తుపెట్టుకోవచ్చు!',
    explanationEn:
        'Hindi vowels are called Swar, like अ (Anar - pomegranate) and आ (Aam - mango).',
    practiceQuestion: 'हिन्दी లో మామిడిపండును (Mango) ఏమంటారు?',
    options: [
      PracticeOption(id: 'aam', emoji: '🥭', label: 'आम (Aam)'),
      PracticeOption(id: 'anar', emoji: '🍎', label: 'अनार (Anar)'),
      PracticeOption(id: 'oon', emoji: '🧶', label: 'ऊन (Oon)'),
    ],
    correctAnswer: 'aam',
    keywords: ['hindi', 'swar', 'aam', 'anar', 'హిందీ', 'स्वर'],
  ),
  Topic(
    id: 'hin_basic_words',
    classLevel: ClassLevels.both,
    subject: 'Hindi',
    titleEn: 'Basic Hindi Words',
    titleTe: 'సులభమైన హిందీ పదాలు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🙏',
      accentColor: AppColors.hindi,
      headerText: 'రోజువారీ హిందీ మాటలు',
      items: [
        VisualItem(emoji: '🙏', label: 'नमस्ते', subLabel: 'నమస్కారం'),
        VisualItem(emoji: '💧', label: 'पानी', subLabel: 'నీళ్ళు'),
        VisualItem(emoji: '🏠', label: 'घर', subLabel: 'ఇల్లు'),
        VisualItem(emoji: '🌸', label: 'फूल', subLabel: 'పువ్వు'),
        VisualItem(emoji: '📚', label: 'किताब', subLabel: 'పుస్తకం'),
        VisualItem(emoji: '😊', label: 'धन्यवाद', subLabel: 'ధన్యవాదాలు'),
      ],
    ),
    explanationTe:
        'ఎవరినైనా కలిసినప్పుడు హిందీలో "నమస్తే" (नमस्ते) అని చెప్తాము.\nనీళ్ళను "పానీ" (पानी), ఇంటిని "ఘర్" (घर) అంటారు.\nరోజూ ఒక కొత్త హిందీ పదం మాట్లాడి చూడండి!',
    explanationEn:
        'Everyday Hindi words: Namaste (hello), Paani (water), Ghar (home), Phool (flower).',
    practiceQuestion: 'హిందీలో నీళ్ళను (Water) ఏమంటారు?',
    options: [
      PracticeOption(id: 'paani', emoji: '💧', label: 'पानी (Paani)'),
      PracticeOption(id: 'ghar', emoji: '🏠', label: 'घर (Ghar)'),
      PracticeOption(id: 'phool', emoji: '🌸', label: 'फूल (Phool)'),
    ],
    correctAnswer: 'paani',
    keywords: ['hindi words', 'namaste', 'paani', 'ghar', 'హిందీ పదాలు'],
  ),
  ...v12ExtraTopics,
];

/// Returns all topics available for a given class and subject.
List<Topic> topicsFor({
  required String classLevel,
  required String subject,
}) {
  return allTopics
      .where((t) => t.appliesToClass(classLevel) && t.subject == subject)
      .toList();
}

/// Returns all topics available for a given class across all subjects.
List<Topic> allTopicsForClass(String classLevel) {
  return allTopics.where((t) => t.appliesToClass(classLevel)).toList();
}

/// Finds subject metadata by name.
SubjectInfo subjectInfoFor(String name) {
  return appSubjects.firstWhere(
    (s) => s.name == name,
    orElse: () => appSubjects.first,
  );
}
