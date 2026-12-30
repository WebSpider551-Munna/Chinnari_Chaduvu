import 'package:material_ui/material_ui.dart';

import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../services/tts_service.dart';
import '../theme/app_theme.dart';

/// Compact bilingual voice (TE / EN), speech rate (Slow / Normal), and
/// optional Auto-Read toggle bar.
class VoiceControls extends StatelessWidget {
  final ProgressService progressService;
  final bool showAutoRead;

  const VoiceControls({
    super.key,
    required this.progressService,
    this.showAutoRead = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final isTelugu = progressService.voiceLanguage == TtsService.langTelugu;
        final isSlow = progressService.speechSlow;
        final autoRead = progressService.autoRead;

        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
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
            if (showAutoRead)
              GestureDetector(
                onTap: () {
                  SoundService.instance.playTap();
                  progressService.setAutoRead(!autoRead);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: autoRead ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: autoRead
                          ? AppColors.primaryDark
                          : Colors.amber.shade300,
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    autoRead ? '🔁 Auto-Read ON' : '🔁 Auto-Read',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: autoRead ? Colors.white : AppColors.textMuted,
                    ),
                  ),
                ),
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
        border: Border.all(color: Colors.amber.shade300, width: 1.5),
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
