/// Curated UKG & Class 1 vocabulary dictionary for Ask AI offline spelling help.
class SpellingEntry {
  final String word;
  final String emoji;
  final String telugu;

  const SpellingEntry({
    required this.word,
    required this.emoji,
    required this.telugu,
  });
}

const Map<String, SpellingEntry> spellingDictionary = {
  // Fruits
  'apple': SpellingEntry(word: 'APPLE', emoji: '🍎', telugu: 'ఆపిల్'),
  'mango': SpellingEntry(word: 'MANGO', emoji: '🥭', telugu: 'మామిడిపండు'),
  'banana': SpellingEntry(word: 'BANANA', emoji: '🍌', telugu: 'అరటిపండు'),
  'grapes': SpellingEntry(word: 'GRAPES', emoji: '🍇', telugu: 'ద్రాక్ష'),
  'orange': SpellingEntry(word: 'ORANGE', emoji: '🍊', telugu: 'నారింజ'),
  'guava': SpellingEntry(word: 'GUAVA', emoji: '🍐', telugu: 'జామపండు'),
  // Vegetables
  'carrot': SpellingEntry(word: 'CARROT', emoji: '🥕', telugu: 'క్యారెట్'),
  'tomato': SpellingEntry(word: 'TOMATO', emoji: '🍅', telugu: 'టమాట'),
  'potato': SpellingEntry(word: 'POTATO', emoji: '🥔', telugu: 'బంగాళాదుంప'),
  'onion': SpellingEntry(word: 'ONION', emoji: '🧅', telugu: 'ఉల్లిపాయ'),
  // Animals
  'lion': SpellingEntry(word: 'LION', emoji: '🦁', telugu: 'సింహం'),
  'tiger': SpellingEntry(word: 'TIGER', emoji: '🐯', telugu: 'పులి'),
  'elephant': SpellingEntry(word: 'ELEPHANT', emoji: '🐘', telugu: 'ఏనుగు'),
  'monkey': SpellingEntry(word: 'MONKEY', emoji: '🐒', telugu: 'కోతి'),
  'rabbit': SpellingEntry(word: 'RABBIT', emoji: '🐰', telugu: 'కుందేలు'),
  'dog': SpellingEntry(word: 'DOG', emoji: '🐶', telugu: 'కుక్క'),
  'cat': SpellingEntry(word: 'CAT', emoji: '🐱', telugu: 'పిల్లి'),
  'cow': SpellingEntry(word: 'COW', emoji: '🐮', telugu: 'ఆవు'),
  'fish': SpellingEntry(word: 'FISH', emoji: '🐟', telugu: 'చేప'),
  'bird': SpellingEntry(word: 'BIRD', emoji: '🐦', telugu: 'పక్షి'),
  // Colours
  'red': SpellingEntry(word: 'RED', emoji: '🔴', telugu: 'ఎరుపు'),
  'blue': SpellingEntry(word: 'BLUE', emoji: '🔵', telugu: 'నీలం'),
  'green': SpellingEntry(word: 'GREEN', emoji: '🟢', telugu: 'ఆకుపచ్చ'),
  'yellow': SpellingEntry(word: 'YELLOW', emoji: '🟡', telugu: 'పసుపు'),
  'pink': SpellingEntry(word: 'PINK', emoji: '🩷', telugu: 'గులాబీ'),
  'white': SpellingEntry(word: 'WHITE', emoji: '⚪', telugu: 'తెలుపు'),
  'black': SpellingEntry(word: 'BLACK', emoji: '⚫', telugu: 'నలుపు'),
  // Nature & everyday words
  'sun': SpellingEntry(word: 'SUN', emoji: '☀️', telugu: 'సూర్యుడు'),
  'moon': SpellingEntry(word: 'MOON', emoji: '🌙', telugu: 'చందమామ'),
  'star': SpellingEntry(word: 'STAR', emoji: '⭐', telugu: 'నక్షత్రం'),
  'tree': SpellingEntry(word: 'TREE', emoji: '🌳', telugu: 'చెట్టు'),
  'flower': SpellingEntry(word: 'FLOWER', emoji: '🌸', telugu: 'పువ్వు'),
  'water': SpellingEntry(word: 'WATER', emoji: '💧', telugu: 'నీళ్ళు'),
  'rain': SpellingEntry(word: 'RAIN', emoji: '🌧️', telugu: 'వాన'),
  'book': SpellingEntry(word: 'BOOK', emoji: '📚', telugu: 'పుస్తకం'),
  'school': SpellingEntry(word: 'SCHOOL', emoji: '🏫', telugu: 'బడి'),
  'home': SpellingEntry(word: 'HOME', emoji: '🏠', telugu: 'ఇల్లు'),
  'ball': SpellingEntry(word: 'BALL', emoji: '⚽', telugu: 'బంతి'),
  'milk': SpellingEntry(word: 'MILK', emoji: '🥛', telugu: 'పాలు'),
  'bus': SpellingEntry(word: 'BUS', emoji: '🚌', telugu: 'బస్సు'),
  'car': SpellingEntry(word: 'CAR', emoji: '🚗', telugu: 'కారు'),
  'train': SpellingEntry(word: 'TRAIN', emoji: '🚂', telugu: 'రైలు'),
  'ship': SpellingEntry(word: 'SHIP', emoji: '🚢', telugu: 'ఓడ'),
  // Shapes
  'circle': SpellingEntry(word: 'CIRCLE', emoji: '⭕', telugu: 'వృత్తం'),
  'square': SpellingEntry(word: 'SQUARE', emoji: '⬜', telugu: 'చతురస్రం'),
  'triangle': SpellingEntry(word: 'TRIANGLE', emoji: '🔺', telugu: 'త్రిభుజం'),
  // Family & Body
  'mother': SpellingEntry(word: 'MOTHER', emoji: '👩', telugu: 'అమ్మ'),
  'father': SpellingEntry(word: 'FATHER', emoji: '👨', telugu: 'నాన్న'),
  'eyes': SpellingEntry(word: 'EYES', emoji: '👀', telugu: 'కళ్ళు'),
  'ears': SpellingEntry(word: 'EARS', emoji: '👂', telugu: 'చెవులు'),
  'nose': SpellingEntry(word: 'NOSE', emoji: '👃', telugu: 'ముక్కు'),
  'hand': SpellingEntry(word: 'HAND', emoji: '✋', telugu: 'చెయ్యి'),
  // Numbers
  'one': SpellingEntry(word: 'ONE', emoji: '1️⃣', telugu: 'ఒకటి'),
  'two': SpellingEntry(word: 'TWO', emoji: '2️⃣', telugu: 'రెండు'),
  'three': SpellingEntry(word: 'THREE', emoji: '3️⃣', telugu: 'మూడు'),
  'four': SpellingEntry(word: 'FOUR', emoji: '4️⃣', telugu: 'నాలుగు'),
  'five': SpellingEntry(word: 'FIVE', emoji: '5️⃣', telugu: 'ఐదు'),
  'ten': SpellingEntry(word: 'TEN', emoji: '🔟', telugu: 'పది'),
  'buddy': SpellingEntry(word: 'BUDDY', emoji: '🦁', telugu: 'స్నేహితుడు'),
};
