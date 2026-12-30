import 'package:material_ui/material_ui.dart';

import '../services/tts_service.dart';
import '../theme/app_theme.dart';
import 'big_button.dart';

/// Animated TTS Listen / Stop button synced with TtsService (Telugu or English).
/// When [linesToSpeak] is provided, reads sentence-by-sentence so the UI can
/// highlight the active line in real time.
class ListenButton extends StatelessWidget {
  final String textToSpeak;
  final List<String>? linesToSpeak;
  final String? englishText;
  final String idleLabel;
  final Color color;

  const ListenButton({
    super.key,
    required this.textToSpeak,
    this.linesToSpeak,
    this.englishText,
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
        final muted = tts.isMuted;
        final isTelugu = tts.isTeluguSelected;
        final resolvedText =
            (!isTelugu && englishText != null && englishText!.isNotEmpty)
                ? englishText!
                : textToSpeak;
        final resolvedIdleLabel = muted
            ? 'Sound Off (Muted)'
            : (isTelugu ? idleLabel : 'Listen (English)');

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BigButton(
              emoji: muted ? '🔇' : (speaking ? '⏹️' : '🔊'),
              label: speaking ? 'ఆపండి (Stop)' : resolvedIdleLabel,
              color: muted
                  ? Colors.grey.shade400
                  : (speaking ? AppColors.retry : color),
              minHeight: 62,
              onPressed: muted
                  ? null
                  : () {
                      if (speaking) {
                        tts.stop();
                      } else if (isTelugu &&
                          linesToSpeak != null &&
                          linesToSpeak!.isNotEmpty) {
                        tts.speakLines(linesToSpeak!);
                      } else {
                        tts.speak(resolvedText);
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
