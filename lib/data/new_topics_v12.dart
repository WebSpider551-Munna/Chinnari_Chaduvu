import 'package:material_ui/material_ui.dart';

import '../models/topic.dart';
import '../theme/app_theme.dart';

/// Additional v1.2 curriculum topics appended into `allTopics` in topics.dart:
/// - Telugu: Gunintalu basics, Colours, Days of the Week, Numbers 1–10
/// - Hindi: Vyanjan basics, Ginti 1–10, Colours & Animals
/// - UKG Maths: Pre-Number Concepts, Missing Numbers
/// - UKG English: Rhyming Words, Phonics Sounds
/// - EVS: My Family, Healthy vs Junk Food, Seasons, Transport, Helpers
const List<Topic> v12ExtraTopics = [
  // ---------------------------------------------------------------------------
  // TELUGU (+4 topics)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'tel_gunintalu',
    classLevel: ClassLevels.both,
    subject: 'Telugu',
    titleEn: 'Gunintalu Basics (గుణింతాలు)',
    titleTe: 'గుణింతాలు: క – కః',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '✍️',
      accentColor: AppColors.telugu,
      headerText: 'క గుణింతం సరదాగా చదువుదాం',
      items: [
        VisualItem(emoji: 'క', label: 'Ka', subLabel: 'కమలం'),
        VisualItem(emoji: 'కా', label: 'Kaa', subLabel: 'కాకి'),
        VisualItem(emoji: 'కి', label: 'Ki', subLabel: 'కిటికీ'),
        VisualItem(emoji: 'కీ', label: 'Kee', subLabel: 'కీర దోస'),
        VisualItem(emoji: 'కు', label: 'Ku', subLabel: 'కుక్క'),
        VisualItem(emoji: 'కూ', label: 'Koo', subLabel: 'కూరగాయలు'),
        VisualItem(emoji: 'కె', label: 'Ke', subLabel: 'కెరటం'),
        VisualItem(emoji: 'కే', label: 'Kae', subLabel: 'కేక్'),
        VisualItem(emoji: 'కొ', label: 'Ko', subLabel: 'కొబ్బరి'),
        VisualItem(emoji: 'కో', label: 'Koe', subLabel: 'కోతి'),
      ],
    ),
    explanationTe:
        'హల్లుకు అచ్చు గుర్తు కలిపితే "గుణింతం" అవుతుంది.\nక, కా, కి, కీ, కు, కూ అని పాటలా చదువుదాం.\nకాకిలో "కా", కోతిలో "కో" శబ్దాన్ని గుర్తించండి!',
    explanationEn:
        'Adding vowel signs to consonants forms Gunintalu: Ka, Kaa, Ki, Kee, Ku, Koo.',
    practiceQuestion: '"కా" తో మొదలయ్యే నల్ల పక్షి ఏది?',
    options: [
      PracticeOption(id: 'crow', emoji: '🐦‍⬛', label: 'కాకి (Crow)'),
      PracticeOption(id: 'monkey', emoji: '🐒', label: 'కోతి (Monkey)'),
      PracticeOption(id: 'dog', emoji: '🐶', label: 'కుక్క (Dog)'),
    ],
    correctAnswer: 'crow',
    keywords: ['gunintalu', 'ka kaa ki', 'గుణింతాలు', 'కాకి', 'telugu'],
  ),
  Topic(
    id: 'tel_colours',
    classLevel: ClassLevels.both,
    subject: 'Telugu',
    titleEn: 'Telugu Colours (రంగులు)',
    titleTe: 'తెలుగు రంగుల పేర్లు',
    visualData: TopicVisualData(
      type: VisualType.swatches,
      heroEmoji: '🎨',
      accentColor: AppColors.telugu,
      headerText: 'అందమైన తెలుగు రంగులు',
      items: [
        VisualItem(emoji: '🍎', label: 'ఎరుపు', subLabel: 'Red', color: Color(0xFFE53935)),
        VisualItem(emoji: '🌻', label: 'పసుపు', subLabel: 'Yellow', color: Color(0xFFFDD835)),
        VisualItem(emoji: '🍃', label: 'ఆకుపచ్చ', subLabel: 'Green', color: Color(0xFF43A047)),
        VisualItem(emoji: '💧', label: 'నీలం', subLabel: 'Blue', color: Color(0xFF1E88E5)),
        VisualItem(emoji: '⚪', label: 'తెలుపు', subLabel: 'White', color: Color(0xFFCFD8DC)),
        VisualItem(emoji: '⬛', label: 'నలుపు', subLabel: 'Black', color: Color(0xFF424242)),
      ],
    ),
    explanationTe:
        'ఆపిల్ ఎరుపు, అరటిపండు పసుపు, ఆకు ఆకుపచ్చ రంగులో ఉంటాయి.\nఆకాశం నీలం రంగులో, పాలు తెలుపు రంగులో ఉంటాయి.\nకాకి నలుపు రంగులో ఉంటుంది!',
    explanationEn:
        'Learn Telugu colour names: Erupu (red), Pasupu (yellow), Akupaccha (green), Neelam (blue).',
    practiceQuestion: 'ఆకాశం ఏ రంగులో ఉంటుంది? (Sky colour)',
    options: [
      PracticeOption(id: 'blue', emoji: '💧', label: 'నీలం (Blue)'),
      PracticeOption(id: 'red', emoji: '🍎', label: 'ఎరుపు (Red)'),
      PracticeOption(id: 'black', emoji: '⬛', label: 'నలుపు (Black)'),
    ],
    correctAnswer: 'blue',
    keywords: ['telugu colours', 'erupu', 'pasupu', 'రంగులు', 'ఎరుపు', 'పసుపు'],
  ),
  Topic(
    id: 'tel_days',
    classLevel: ClassLevels.both,
    subject: 'Telugu',
    titleEn: 'Days of the Week (వారాలు)',
    titleTe: 'వారాల పేర్లు (7 రోజులు)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '📅',
      accentColor: AppColors.telugu,
      headerText: 'వారానికి 7 రోజులు',
      items: [
        VisualItem(emoji: '☀️', label: 'ఆదివారం', subLabel: 'Sunday'),
        VisualItem(emoji: '🌙', label: 'సోమవారం', subLabel: 'Monday'),
        VisualItem(emoji: '🔥', label: 'మంగళవారం', subLabel: 'Tuesday'),
        VisualItem(emoji: '🌿', label: 'బుధవారం', subLabel: 'Wednesday'),
        VisualItem(emoji: '⭐', label: 'గురువారం', subLabel: 'Thursday'),
        VisualItem(emoji: '🌸', label: 'శుక్రవారం', subLabel: 'Friday'),
        VisualItem(emoji: '🪐', label: 'శనివారం', subLabel: 'Saturday'),
      ],
    ),
    explanationTe:
        'ఒక వారంలో మొత్తం 7 రోజులు ఉంటాయి.\nఆదివారం సెలవు రోజు — స్నేహితులతో ఆడుకోవచ్చు!\nసోమవారం నుండి శనివారం వరకు బడికి వెళ్తాము.',
    explanationEn:
        'There are 7 days in a week, from Adivaram (Sunday) to Shanivaram (Saturday).',
    practiceQuestion: 'వారంలో మొత్తం ఎన్ని రోజులు ఉంటాయి?',
    options: [
      PracticeOption(id: '5', emoji: '5️⃣', label: '5 రోజులు'),
      PracticeOption(id: '7', emoji: '7️⃣', label: '7 రోజులు'),
      PracticeOption(id: '10', emoji: '🔟', label: '10 రోజులు'),
    ],
    correctAnswer: '7',
    keywords: ['days', 'week', 'వారాలు', 'ఆదివారం', 'సోమవారం', 'vaaralu'],
  ),
  Topic(
    id: 'tel_numbers',
    classLevel: ClassLevels.both,
    subject: 'Telugu',
    titleEn: 'Telugu Numbers (అంకెలు)',
    titleTe: 'తెలుగు అంకెలు (1–10)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🔟',
      accentColor: AppColors.telugu,
      headerText: 'అంకెలను తెలుగులో చదువుదాం',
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
      ],
    ),
    explanationTe:
        'ఒకటి నుండి పది వరకు తెలుగులో అంకెలు నేర్చుకుందాం.\nమనకు రెండు కళ్ళు, ఐదు వేళ్ళు (ఒక చేతికి), పది వేళ్ళు (రెండు చేతులకు)!\nరోజూ ఇంట్లో వస్తువులు తెలుగులో లెక్కించండి.',
    explanationEn:
        'Count 1 to 10 in Telugu: Okati, Rendu, Moodu, Naalugu, Aidu up to Padi.',
    practiceQuestion: '5 ని తెలుగులో ఏమంటారు?',
    options: [
      PracticeOption(id: 'three', emoji: '3️⃣', label: 'మూడు'),
      PracticeOption(id: 'five', emoji: '5️⃣', label: 'ఐదు'),
      PracticeOption(id: 'ten', emoji: '🔟', label: 'పది'),
    ],
    correctAnswer: 'five',
    keywords: ['telugu numbers', 'ankelu', 'okati', 'అంకెలు', 'ఒకటి', 'ఐదు'],
  ),

  // ---------------------------------------------------------------------------
  // HINDI (+3 topics)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'hin_vyanjan',
    classLevel: ClassLevels.both,
    subject: 'Hindi',
    titleEn: 'Hindi Consonants (व्यंजन)',
    titleTe: 'హిందీ హల్లులు (क – म)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🪷',
      accentColor: AppColors.hindi,
      headerText: 'हिन्दी व्यंजन — తెలుగులో అర్థం',
      items: [
        VisualItem(emoji: 'क', label: 'कमल', subLabel: 'కమలం'),
        VisualItem(emoji: 'ख', label: 'खरगोश', subLabel: 'కుందేలు'),
        VisualItem(emoji: 'ग', label: 'गाय', subLabel: 'ఆవు'),
        VisualItem(emoji: 'च', label: 'चाँद', subLabel: 'చందమామ'),
        VisualItem(emoji: 'त', label: 'तारा', subLabel: 'నక్షత్రం'),
        VisualItem(emoji: 'म', label: 'मछली', subLabel: 'చేప'),
      ],
    ),
    explanationTe:
        'హిందీలో హల్లులను "వ్యంజన్" (व्यंजन) అంటారు.\nक అంటే కమలం (कमल), ख అంటే కుందేలు (खरगोश), म అంటే చేప (मछली).\nచిన్న బొమ్మలతో చదివితే హిందీ చాలా సులభం!',
    explanationEn:
        'Hindi consonants (Vyanjan): क Kamal (lotus), ख Khargosh (rabbit), म Machhli (fish).',
    practiceQuestion: 'हिन्दी లో కుందేలును (Rabbit) ఏమంటారు?',
    options: [
      PracticeOption(id: 'rabbit', emoji: '🐰', label: 'खरगोश (Khargosh)'),
      PracticeOption(id: 'fish', emoji: '🐟', label: 'मछली (Machhli)'),
      PracticeOption(id: 'lotus', emoji: '🪷', label: 'कमल (Kamal)'),
    ],
    correctAnswer: 'rabbit',
    keywords: ['vyanjan', 'hindi consonants', 'kamal', 'व्यंजन', 'हिन्दी'],
  ),
  Topic(
    id: 'hin_ginti',
    classLevel: ClassLevels.both,
    subject: 'Hindi',
    titleEn: 'Hindi Counting 1–10 (गिनती)',
    titleTe: 'హిందీ అంకెలు (गिनती 1–10)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🔢',
      accentColor: AppColors.hindi,
      headerText: 'एक, दो, तीन — సరదాగా లెక్కిద్దాం',
      items: [
        VisualItem(emoji: '1', label: 'एक', subLabel: 'ఒకటి'),
        VisualItem(emoji: '2', label: 'दो', subLabel: 'రెండు'),
        VisualItem(emoji: '3', label: 'तीन', subLabel: 'మూడు'),
        VisualItem(emoji: '4', label: 'चार', subLabel: 'నాలుగు'),
        VisualItem(emoji: '5', label: 'पाँच', subLabel: 'ఐదు'),
        VisualItem(emoji: '6', label: 'छह', subLabel: 'ఆరు'),
        VisualItem(emoji: '7', label: 'सात', subLabel: 'ఏడు'),
        VisualItem(emoji: '8', label: 'आठ', subLabel: 'ఎనిమిది'),
        VisualItem(emoji: '9', label: 'नौ', subLabel: 'తొమ్మిది'),
        VisualItem(emoji: '10', label: 'दस', subLabel: 'పది'),
      ],
    ),
    explanationTe:
        'హిందీలో 1 నుండి 10 వరకు లెక్కింపును "గిన్తీ" (गिनती) అంటారు.\nఏక్ (1), దో (2), తీన్ (3), చార్ (4), పాంచ్ (5).\nమన రెండు చేతుల వేళ్ళు కలిపి "దస్" (10)!',
    explanationEn:
        'Hindi counting 1–10: Ek, Do, Teen, Chaar, Paanch, Chhah, Saat, Aath, Nau, Das.',
    practiceQuestion: 'హిందీలో 3 ని ఏమంటారు?',
    options: [
      PracticeOption(id: 'do', emoji: '2️⃣', label: 'दो (Do)'),
      PracticeOption(id: 'teen', emoji: '3️⃣', label: 'तीन (Teen)'),
      PracticeOption(id: 'das', emoji: '🔟', label: 'दस (Das)'),
    ],
    correctAnswer: 'teen',
    keywords: ['ginti', 'hindi numbers', 'ek do teen', 'गिनती', 'हिन्दी'],
  ),
  Topic(
    id: 'hin_colours_animals',
    classLevel: ClassLevels.both,
    subject: 'Hindi',
    titleEn: 'Hindi Colours & Animals',
    titleTe: 'రంగులు & జంతువులు (హిందీ)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🦁',
      accentColor: AppColors.hindi,
      headerText: 'रंग और जानवर',
      items: [
        VisualItem(emoji: '🍎', label: 'लाल', subLabel: 'ఎరుపు (Red)'),
        VisualItem(emoji: '💧', label: 'नीला', subLabel: 'నీలం (Blue)'),
        VisualItem(emoji: '🍃', label: 'हरा', subLabel: 'ఆకుపచ్చ (Green)'),
        VisualItem(emoji: '🦁', label: 'शेर', subLabel: 'సింహం (Lion)'),
        VisualItem(emoji: '🐘', label: 'हाथी', subLabel: 'ఏనుగు (Elephant)'),
        VisualItem(emoji: '🐶', label: 'कुत्ता', subLabel: 'కుక్క (Dog)'),
      ],
    ),
    explanationTe:
        'హిందీలో ఎరుపును "లాల్" (लाल), ఆకుపచ్చను "హరా" (हरा) అంటారు.\nసింహాన్ని "షేర్" (शेर), ఏనుగును "హాథీ" (हाथी) అంటారు.\nషేరూ భాయ్ లాగే మనమంతా సరదాగా నేర్చుకుందాం!',
    explanationEn:
        'Laal (red), Neela (blue), Hara (green), Sher (lion), Haathi (elephant), Kutta (dog).',
    practiceQuestion: 'సింహాన్ని (Lion) హిందీలో ఏమంటారు?',
    options: [
      PracticeOption(id: 'sher', emoji: '🦁', label: 'शेर (Sher)'),
      PracticeOption(id: 'haathi', emoji: '🐘', label: 'हाथी (Haathi)'),
      PracticeOption(id: 'kutta', emoji: '🐶', label: 'कुत्ता (Kutta)'),
    ],
    correctAnswer: 'sher',
    keywords: ['sher', 'haathi', 'laal', 'hindi colours', 'hindi animals', 'शेर'],
  ),

  // ---------------------------------------------------------------------------
  // UKG MATHS (+2 topics)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'ukg_math_prenumber',
    classLevel: ClassLevels.ukg,
    subject: 'Maths',
    titleEn: 'Pre-Number Concepts',
    titleTe: 'పొడవు, బరువు, లోపల-బయట',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '📏',
      accentColor: AppColors.maths,
      headerText: 'వస్తువులను పోల్చి చూద్దాం',
      items: [
        VisualItem(emoji: '🦒', label: 'Tall', subLabel: 'పొడవు (జిరాఫీ)'),
        VisualItem(emoji: '🐇', label: 'Short', subLabel: 'పొట్టి (కుందేలు)'),
        VisualItem(emoji: '🐘', label: 'Heavy', subLabel: 'బరువు (ఏనుగు)'),
        VisualItem(emoji: '🪶', label: 'Light', subLabel: 'తేలిక (ఈక)'),
        VisualItem(emoji: '🧺', label: 'In', subLabel: 'లోపల'),
        VisualItem(emoji: '⚽', label: 'Out', subLabel: 'బయట'),
      ],
    ),
    explanationTe:
        'జిరాఫీ పొడవుగా (Tall), కుందేలు పొట్టిగా (Short) ఉంటుంది.\nఏనుగు చాలా బరువు (Heavy), పక్షి ఈక చాలా తేలిక (Light).\nబుట్ట లోపల "In", బయట "Out" అని చెబుతాం!',
    explanationEn:
        'Compare sizes and positions: Tall vs Short, Heavy vs Light, and In vs Out.',
    practiceQuestion: 'వీటిలో ఏది చాలా తేలికగా (Light) ఉంటుంది?',
    options: [
      PracticeOption(id: 'feather', emoji: '🪶', label: 'Feather (ఈక)'),
      PracticeOption(id: 'elephant', emoji: '🐘', label: 'Elephant (ఏనుగు)'),
      PracticeOption(id: 'rock', emoji: '🪨', label: 'Rock (రాయి)'),
    ],
    correctAnswer: 'feather',
    keywords: ['tall', 'short', 'heavy', 'light', 'in', 'out', 'pre number'],
  ),
  Topic(
    id: 'ukg_math_missing_numbers',
    classLevel: ClassLevels.ukg,
    subject: 'Maths',
    titleEn: 'Missing Numbers',
    titleTe: 'మధ్యలో లేని సంఖ్యలు',
    visualData: TopicVisualData(
      type: VisualType.sequence,
      heroEmoji: '❓',
      accentColor: AppColors.maths,
      headerText: 'మధ్యలో ఏ సంఖ్య దాక్కుంది?',
      items: [
        VisualItem(emoji: '3️⃣', label: '3', subLabel: 'మూడు', color: Color(0xFFFFE0B2)),
        VisualItem(emoji: '❓', label: '4', subLabel: 'నాలుగు!', color: Color(0xFFFFF1A8)),
        VisualItem(emoji: '5️⃣', label: '5', subLabel: 'ఐదు', color: Color(0xFFC8E6C9)),
      ],
      footerText: '1, _, 3 → 2   |   8, _, 10 → 9   |   11, _, 13 → 12',
    ),
    explanationTe:
        'వరుసలో ఒక సంఖ్య దాక్కున్నప్పుడు ముందు సంఖ్య తర్వాత వచ్చేది గుర్తుచేసుకోవాలి.\n3 మరియు 5 మధ్యలో దాక్కున్న సంఖ్య 4!\nఇలా పాటలా లెక్కిస్తే మిస్సింగ్ నంబర్స్ వెంటనే దొరుకుతాయి.',
    explanationEn:
        'Find the number hiding between two numbers by counting forward in order.',
    practiceQuestion: '8 , ___ , 10 — మధ్యలో ఏ సంఖ్య వస్తుంది?',
    options: [
      PracticeOption(id: '7', emoji: '7️⃣', label: '7'),
      PracticeOption(id: '9', emoji: '9️⃣', label: '9'),
      PracticeOption(id: '11', emoji: '🔟', label: '11'),
    ],
    correctAnswer: '9',
    keywords: ['missing', 'missing numbers', 'between', 'మధ్య సంఖ్యలు'],
  ),

  // ---------------------------------------------------------------------------
  // UKG ENGLISH (+2 topics)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'ukg_eng_rhyming',
    classLevel: ClassLevels.ukg,
    subject: 'English',
    titleEn: 'Rhyming Words',
    titleTe: 'ప్రాస పదాలు (Rhyming)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🎶',
      accentColor: AppColors.english,
      headerText: 'ఒకే శబ్దంతో ముగిసే పదాలు!',
      items: [
        VisualItem(emoji: '🐱', label: 'CAT', subLabel: '↔ HAT 🎩'),
        VisualItem(emoji: '🐶', label: 'DOG', subLabel: '↔ LOG 🪵'),
        VisualItem(emoji: '☀️', label: 'SUN', subLabel: '↔ RUN 🏃'),
        VisualItem(emoji: '🍯', label: 'POT', subLabel: '↔ HOT 🔥'),
        VisualItem(emoji: '🖊️', label: 'PEN', subLabel: '↔ HEN 🐔'),
        VisualItem(emoji: '🚗', label: 'CAR', subLabel: '↔ STAR ⭐'),
      ],
    ),
    explanationTe:
        'చివర్లో ఒకే రకమైన శబ్దం వచ్చే పదాలను ప్రాస పదాలు (Rhyming Words) అంటారు.\nCAT – HAT – BAT, SUN – RUN లాగా పాటలా అనిపిస్తాయి.\nప్రాస పదాలు నేర్చుకుంటే ఇంగ్లీష్ రైమ్స్ చాలా సరదాగా ఉంటాయి!',
    explanationEn:
        'Rhyming words end with the same sound, like CAT–HAT, SUN–RUN, and CAR–STAR.',
    practiceQuestion: 'CAT కి సరిపోయే ప్రాస పదం (Rhyming word) ఏది?',
    options: [
      PracticeOption(id: 'hat', emoji: '🎩', label: 'HAT'),
      PracticeOption(id: 'sun', emoji: '☀️', label: 'SUN'),
      PracticeOption(id: 'dog', emoji: '🐶', label: 'DOG'),
    ],
    correctAnswer: 'hat',
    keywords: ['rhyming', 'rhyme', 'cat hat', 'ప్రాస పదాలు'],
  ),
  Topic(
    id: 'ukg_eng_phonics',
    classLevel: ClassLevels.ukg,
    subject: 'English',
    titleEn: 'Phonics Sounds',
    titleTe: 'అక్షరాల శబ్దాలు (Phonics)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🔊',
      accentColor: AppColors.english,
      headerText: 'ప్రతి అక్షరానికి ఒక శబ్దం ఉంది!',
      items: [
        VisualItem(emoji: '🍎', label: 'A says /a/', subLabel: 'Apple, Ant'),
        VisualItem(emoji: '⚽', label: 'B says /b/', subLabel: 'Ball, Bat'),
        VisualItem(emoji: '🐱', label: 'C says /k/', subLabel: 'Cat, Cup'),
        VisualItem(emoji: '🐶', label: 'D says /d/', subLabel: 'Dog, Drum'),
        VisualItem(emoji: '🐟', label: 'F says /f/', subLabel: 'Fish, Fan'),
        VisualItem(emoji: '🦁', label: 'L says /l/', subLabel: 'Lion, Leaf'),
      ],
    ),
    explanationTe:
        'ప్రతి ఇంగ్లీష్ అక్షరం ఒక ప్రత్యేక శబ్దం చేస్తుంది.\nA అంటే "ఆ" (Apple), B అంటే "బ" (Ball), L అంటే "ల" (Lion).\nఈ శబ్దాలను కలిపి చదివితే కొత్త పదాలు ఇట్టే చదివేస్తాం!',
    explanationEn:
        'Every letter makes a sound: A /a/ Apple, B /b/ Ball, C /k/ Cat, L /l/ Lion.',
    practiceQuestion: '🦁 Lion ఏ అక్షరపు శబ్దంతో మొదలవుతుంది?',
    options: [
      PracticeOption(id: 'l', emoji: '🦁', label: 'L (/l/)'),
      PracticeOption(id: 'b', emoji: '⚽', label: 'B (/b/)'),
      PracticeOption(id: 's', emoji: '☀️', label: 'S (/s/)'),
    ],
    correctAnswer: 'l',
    keywords: ['phonics', 'sounds', 'letter sounds', 'ఫోనిక్స్'],
  ),

  // ---------------------------------------------------------------------------
  // CLASS 1 EVS (+5 topics — also available to UKG!)
  // ---------------------------------------------------------------------------
  Topic(
    id: 'evs_my_family',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'My Family',
    titleTe: 'నా కుటుంబం',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '👨‍👩‍👧‍👦',
      accentColor: AppColors.evs,
      headerText: 'ప్రేమగా ఉండే మన కుటుంబం',
      items: [
        VisualItem(emoji: '👩', label: 'Mother', subLabel: 'అమ్మ'),
        VisualItem(emoji: '👨', label: 'Father', subLabel: 'నాన్న'),
        VisualItem(emoji: '👵', label: 'Grandma', subLabel: 'అమ్మమ్మ / నానమ్మ'),
        VisualItem(emoji: '👴', label: 'Grandpa', subLabel: 'తాతయ్య'),
        VisualItem(emoji: '👧', label: 'Sister', subLabel: 'అక్క / చెల్లి'),
        VisualItem(emoji: '👦', label: 'Brother', subLabel: 'అన్న / తమ్ముడు'),
      ],
    ),
    explanationTe:
        'అమ్మ, నాన్న, తాతయ్య, నానమ్మ, అక్క, తమ్ముడు అందరూ కలిస్తే మన కుటుంబం.\nకుటుంబంలో అందరూ ఒకరినొకరు ప్రేమగా, సహాయంగా చూసుకుంటారు.\nపెద్దలను ఎప్పుడూ గౌరవించాలి!',
    explanationEn:
        'Parents, grandparents, and siblings together make a loving family who help each other.',
    practiceQuestion: 'నాన్నగారి నాన్నను (Father’s father) ఏమంటారు?',
    options: [
      PracticeOption(id: 'grandpa', emoji: '👴', label: 'Grandpa (తాతయ్య)'),
      PracticeOption(id: 'brother', emoji: '👦', label: 'Brother (తమ్ముడు)'),
      PracticeOption(id: 'sister', emoji: '👧', label: 'Sister (చెల్లి)'),
    ],
    correctAnswer: 'grandpa',
    keywords: ['family', 'mother', 'father', 'grandpa', 'కుటుంబం', 'అమ్మ', 'నాన్న'],
  ),
  Topic(
    id: 'evs_healthy_food',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'Healthy vs Junk Food',
    titleTe: 'మంచి ఆహారం vs జంక్ ఫుడ్',
    visualData: TopicVisualData(
      type: VisualType.compare,
      heroEmoji: '🥗',
      accentColor: AppColors.evs,
      headerText: 'ఏది మనకు బలం ఇస్తుంది?',
      items: [
        VisualItem(
          emoji: '🍎🥛🥗',
          label: 'Healthy (మంచి ఆహారం)',
          subLabel: 'పండ్లు, పాలు, కూరగాయలు',
          color: Color(0xFFE8F5E9),
        ),
        VisualItem(
          emoji: '🍔🍟🍭',
          label: 'Junk (జంక్ ఫుడ్)',
          subLabel: 'చిప్స్, బర్గర్, స్వీట్లు',
          color: Color(0xFFFFEBEE),
        ),
      ],
      footerText: 'బలమైన పిల్లలు రోజూ మంచి ఆహారమే తింటారు! 💪',
    ),
    explanationTe:
        'పండ్లు, కూరగాయలు, పాలు, పప్పు లాంటివి మంచి ఆహారం (Healthy Food).\nచిప్స్, కూల్‌డ్రింక్స్, ఎక్కువ చాక్లెట్లు జంక్ ఫుడ్ — ఇవి రోజూ తినకూడదు.\nమంచి ఆహారం తింటే మనం ఎప్పుడూ హుషారుగా ఉంటాము!',
    explanationEn:
        'Fruits, milk, and vegetables give strength. Junk food should only be an occasional treat.',
    practiceQuestion: 'వీటిలో ఆరోగ్యకరమైన (Healthy) ఆహారం ఏది?',
    options: [
      PracticeOption(id: 'milk', emoji: '🥛', label: 'Milk & Fruit (పాలు, పండు)'),
      PracticeOption(id: 'chips', emoji: '🍟', label: 'Chips (చిప్స్)'),
      PracticeOption(id: 'candy', emoji: '🍭', label: 'Candy (మిఠాయి)'),
    ],
    correctAnswer: 'milk',
    keywords: ['healthy', 'junk', 'food', 'milk', 'ఆహారం', 'మంచి ఆహారం'],
  ),
  Topic(
    id: 'evs_seasons',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'Seasons',
    titleTe: 'ఋతువులు (కాలాల్లో మార్పు)',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🌦️',
      accentColor: AppColors.evs,
      headerText: 'ముఖ్యమైన మూడు కాలాలు',
      items: [
        VisualItem(emoji: '☀️', label: 'Summer', subLabel: 'వేసవికాలం (ఎండ)'),
        VisualItem(emoji: '🌧️', label: 'Rainy', subLabel: 'వర్షాకాలం (గొడుగు)'),
        VisualItem(emoji: '❄️', label: 'Winter', subLabel: 'చలికాలం (స్వెటర్)'),
        VisualItem(emoji: '🍉', label: 'Mango/Melon', subLabel: 'వేసవి పండ్లు'),
        VisualItem(emoji: '☂️', label: 'Umbrella', subLabel: 'వానలో రక్షణ'),
        VisualItem(emoji: '🧣', label: 'Scarf', subLabel: 'చలిలో వెచ్చదనం'),
      ],
    ),
    explanationTe:
        'వేసవికాలంలో ఎండ ఎక్కువగా ఉంటుంది, కాటన్ బట్టలు వేసుకుంటాము.\nవర్షాకాలంలో వాన కురుస్తుంది — బయటకు వెళ్ళేటప్పుడు గొడుగు వాడతాము.\nచలికాలంలో చలి ఉంటుంది కాబట్టి స్వెటర్ వేసుకుంటాము!',
    explanationEn:
        'Summer is sunny, Rainy season brings rain (use umbrella), and Winter is cold (wear sweaters).',
    practiceQuestion: 'వాన కురిసేటప్పుడు మనం ఏం వాడతాము?',
    options: [
      PracticeOption(id: 'umbrella', emoji: '☂️', label: 'Umbrella (గొడుగు)'),
      PracticeOption(id: 'icecream', emoji: '🍦', label: 'Ice cream'),
      PracticeOption(id: 'sunglass', emoji: '🕶️', label: 'Sunglasses'),
    ],
    correctAnswer: 'umbrella',
    keywords: ['seasons', 'summer', 'rainy', 'winter', 'ఋతువులు', 'వేసవి', 'వర్షాకాలం'],
  ),
  Topic(
    id: 'evs_transport',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'Means of Transport',
    titleTe: 'ప్రయాణ సాధనాలు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🚌',
      accentColor: AppColors.evs,
      headerText: 'నేలపై, నీటిలో, ఆకాశంలో!',
      items: [
        VisualItem(emoji: '🚌', label: 'Bus', subLabel: 'రోడ్డుపై (Land)'),
        VisualItem(emoji: '🚂', label: 'Train', subLabel: 'రైలు పట్టాలు (Land)'),
        VisualItem(emoji: '🚲', label: 'Bicycle', subLabel: 'సైకిల్ (Land)'),
        VisualItem(emoji: '🚢', label: 'Ship', subLabel: 'నీటిపై (Water)'),
        VisualItem(emoji: '⛵', label: 'Boat', subLabel: 'పడవ (Water)'),
        VisualItem(emoji: '✈️', label: 'Aeroplane', subLabel: 'ఆకాశంలో (Air)'),
      ],
    ),
    explanationTe:
        'బస్సు, కారు, సైకిల్ నేలపై నడుస్తాయి (Land Transport).\nపడవ, ఓడ నీటిపై ప్రయాణిస్తాయి (Water Transport).\nవిమానం ఆకాశంలో వేగంగా ఎగురుతుంది (Air Transport)!',
    explanationEn:
        'Buses and trains travel on land, boats and ships on water, and aeroplanes in the sky.',
    practiceQuestion: 'ఆకాశంలో ఎగిరే ప్రయాణ సాధనం ఏది?',
    options: [
      PracticeOption(id: 'plane', emoji: '✈️', label: 'Aeroplane (విమానం)'),
      PracticeOption(id: 'bus', emoji: '🚌', label: 'Bus (బస్సు)'),
      PracticeOption(id: 'boat', emoji: '⛵', label: 'Boat (పడవ)'),
    ],
    correctAnswer: 'plane',
    keywords: ['transport', 'bus', 'train', 'ship', 'aeroplane', 'ప్రయాణం', 'విమానం'],
  ),
  Topic(
    id: 'evs_helpers',
    classLevel: ClassLevels.both,
    subject: 'EVS',
    titleEn: 'Helpers Around Us',
    titleTe: 'మనకు సహాయం చేసేవారు',
    visualData: TopicVisualData(
      type: VisualType.tiles,
      heroEmoji: '🧑‍⚕️',
      accentColor: AppColors.evs,
      headerText: 'సమాజానికి సహాయం చేసే హీరోలు!',
      items: [
        VisualItem(emoji: '👩‍🏫', label: 'Teacher', subLabel: 'పాఠాలు చెబుతారు'),
        VisualItem(emoji: '🧑‍⚕️', label: 'Doctor', subLabel: 'వైద్యం చేస్తారు'),
        VisualItem(emoji: '👮', label: 'Police', subLabel: 'రక్షణ కల్పిస్తారు'),
        VisualItem(emoji: '🧑‍🚒', label: 'Firefighter', subLabel: 'మంటలు ఆర్పుతారు'),
        VisualItem(emoji: '🧑‍🌾', label: 'Farmer', subLabel: 'పంటలు పండిస్తారు'),
        VisualItem(emoji: '📬', label: 'Postman', subLabel: 'ఉత్తరాలు తెస్తారు'),
      ],
    ),
    explanationTe:
        'టీచర్ మనకు చదువు చెబుతారు, డాక్టర్ జబ్బు తగ్గిస్తారు.\nరైతు మనందరికీ ఆహారం పండిస్తారు, పోలీసులు మనకు రక్షణ ఇస్తారు.\nవీరందరికీ మనం ఎప్పుడూ "ధన్యవాదాలు" చెప్పాలి!',
    explanationEn:
        'Teachers teach us, doctors heal us, farmers grow food, and police keep us safe.',
    practiceQuestion: 'మనకు జబ్బు వచ్చినప్పుడు ఎవరు వైద్యం చేస్తారు?',
    options: [
      PracticeOption(id: 'doctor', emoji: '🧑‍⚕️', label: 'Doctor (డాక్టర్)'),
      PracticeOption(id: 'farmer', emoji: '🧑‍🌾', label: 'Farmer (రైతు)'),
      PracticeOption(id: 'postman', emoji: '📬', label: 'Postman (పోస్ట్‌మ్యాన్)'),
    ],
    correctAnswer: 'doctor',
    keywords: ['helpers', 'doctor', 'teacher', 'farmer', 'police', 'సహాయం', 'డాక్టర్'],
  ),
];
