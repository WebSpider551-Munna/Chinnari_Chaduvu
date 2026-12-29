import 'package:material_ui/material_ui.dart';

import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import 'big_button.dart';

/// Animated Telugu TTS Listen / Stop button synced with TtsService.
class ListenButton extends StatelessWidget {
  final String textToSpeak;
  final String idleLabel;
  final Color color;

  const ListenButton({
    super.key,
    required this.textToSpeak,
    this.idleLabel = 'వినండి (Listen)',
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    final tts = TtsService.instance;
    return ListenableBuilder(
      listenable: tts,
      builder: (context, _) {
        final speaking = tts.isSpeaking;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BigButton(
              emoji: speaking ? '⏹️' : '🔊',
              label: speaking ? 'ఆపండి (Stop)' : idleLabel,
              color: speaking ? AppColors.retry : color,
              minHeight: 62,
              onPressed: () {
                if (speaking) {
                  tts.stop();
                } else {
                  tts.speak(textToSpeak);
                }
              },
            ),
            if (tts.statusMessage != null) ...[
              const SizedBox(height: 6),
              Text(
                tts.statusMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
