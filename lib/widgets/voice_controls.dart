import 'package:material_ui/material_ui.dart';

import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';

/// Compact bilingual voice (TE / EN) and speech rate (Slow / Normal) bar.
class VoiceControls extends StatelessWidget {
  final ProgressService progressService;

  const VoiceControls({super.key, required this.progressService});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final isTelugu = progressService.voiceLanguage == TtsService.langTelugu;
        final isSlow = progressService.speechSlow;

        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 8,
          children: [
            _ChipGroup(
              children: [
                _TogglePill(
                  label: 'TE తెలుగు',
                  selected: isTelugu,
                  selectedColor: AppColors.telugu,
                  onTap: () {
                    SoundService.instance.playTap();
                    progressService.setVoiceLanguage(TtsService.langTelugu);
                  },
                ),
                _TogglePill(
                  label: 'EN',
                  selected: !isTelugu,
                  selectedColor: AppColors.english,
                  onTap: () {
                    SoundService.instance.playTap();
                    progressService.setVoiceLanguage(TtsService.langEnglish);
                  },
                ),
              ],
            ),
            _ChipGroup(
              children: [
                _TogglePill(
                  label: '🐢 Slow',
                  selected: isSlow,
                  selectedColor: AppColors.ukg,
                  onTap: () {
                    SoundService.instance.playTap();
                    progressService.setSpeechSlow(true);
                  },
                ),
                _TogglePill(
                  label: '▶ Normal',
                  selected: !isSlow,
                  selectedColor: AppColors.class1,
                  onTap: () {
                    SoundService.instance.playTap();
                    progressService.setSpeechSlow(false);
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _ChipGroup extends StatelessWidget {
  final List<Widget> children;

  const _ChipGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.orange.shade200, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}

class _TogglePill extends StatelessWidget {
  final String label;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  const _TogglePill({
    required this.label,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? selectedColor : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: selected ? Colors.white : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
