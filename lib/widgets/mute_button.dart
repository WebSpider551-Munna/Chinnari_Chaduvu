import 'package:material_ui/material_ui.dart';

import '../services/progress_service.dart';
import '../services/sound_service.dart';
import '../theme/app_theme.dart';

/// Compact mute/unmute icon button synced with ProgressService & SoundService.
class MuteButton extends StatelessWidget {
  final ProgressService progressService;

  const MuteButton({super.key, required this.progressService});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final enabled = progressService.soundEnabled;
        return IconButton(
          tooltip: enabled ? 'Mute sounds & voice' : 'Unmute sounds & voice',
          onPressed: () async {
            final next = !enabled;
            await progressService.setSoundEnabled(next);
            if (next) {
              SoundService.instance.playTap();
            }
          },
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: enabled ? Colors.white : Colors.grey.shade200,
              shape: BoxShape.circle,
              border: Border.all(
                color: enabled
                    ? AppColors.primary.withValues(alpha: 0.4)
                    : Colors.grey.shade400,
                width: 1.5,
              ),
            ),
            child: Icon(
              enabled ? Icons.volume_up_rounded : Icons.volume_off_rounded,
              color: enabled ? AppColors.primary : Colors.grey.shade600,
              size: 20,
            ),
          ),
        );
      },
    );
  }
}
