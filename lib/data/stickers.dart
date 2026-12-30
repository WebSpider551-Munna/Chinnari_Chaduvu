import 'package:material_ui/material_ui.dart';

/// Collectible sticker unlocked every 5 stars earned (kid-safe motivation!).
class StickerInfo {
  final String id;
  final String emoji;
  final String title;
  final String titleTe;
  final int requiredStars;
  final Color color;

  const StickerInfo({
    required this.id,
    required this.emoji,
    required this.title,
    required this.titleTe,
    required this.requiredStars,
    required this.color,
  });
}

const List<StickerInfo> allStickers = [
  StickerInfo(
    id: 'cub_welcome',
    emoji: '🦁',
    title: 'Little Cub',
    titleTe: 'చిట్టి సింహం',
    requiredStars: 1,
    color: Color(0xFFFFB74D),
  ),
  StickerInfo(
    id: 'cub_duo',
    emoji: '🦁🦁',
    title: 'Buddy Duo',
    titleTe: 'చిట్టి జంట',
    requiredStars: 5,
    color: Color(0xFF1CB8A6),
  ),
  StickerInfo(
    id: 'butterfly',
    emoji: '🦋',
    title: 'Bright Butterfly',
    titleTe: 'సీతాకోకచిలుక',
    requiredStars: 10,
    color: Color(0xFF42A5F5),
  ),
  StickerInfo(
    id: 'rocket',
    emoji: '🚀',
    title: 'Star Rocket',
    titleTe: 'రాకెట్ వీరుడు',
    requiredStars: 15,
    color: Color(0xFF7E57C2),
  ),
  StickerInfo(
    id: 'rainbow',
    emoji: '🌈',
    title: 'Rainbow Reader',
    titleTe: 'ఇంద్రధనుస్సు',
    requiredStars: 20,
    color: Color(0xFFEC407A),
  ),
  StickerInfo(
    id: 'elephant',
    emoji: '🐘',
    title: 'Wise Elephant',
    titleTe: 'తెలివైన ఏనుగు',
    requiredStars: 25,
    color: Color(0xFF26A69A),
  ),
  StickerInfo(
    id: 'trophy',
    emoji: '🏆',
    title: 'Quiz Champ',
    titleTe: 'క్విజ్ విజేత',
    requiredStars: 30,
    color: Color(0xFFFFA000),
  ),
  StickerInfo(
    id: 'crown',
    emoji: '👑',
    title: 'Lion King',
    titleTe: 'చదువుల రాజు',
    requiredStars: 35,
    color: Color(0xFFFF7043),
  ),
  StickerInfo(
    id: 'superstar',
    emoji: '🌟',
    title: 'Super Buddy',
    titleTe: 'సూపర్ స్టార్',
    requiredStars: 40,
    color: Color(0xFF39B55C),
  ),
];

/// Returns all stickers unlocked with `stars` earned so far.
List<StickerInfo> unlockedStickersFor(int stars) {
  return allStickers.where((s) => stars >= s.requiredStars).toList();
}

/// Returns the next sticker waiting to be unlocked, or null if all are unlocked.
StickerInfo? nextStickerFor(int stars) {
  for (final s in allStickers) {
    if (stars < s.requiredStars) return s;
  }
  return null;
}
