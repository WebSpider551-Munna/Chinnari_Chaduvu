import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../services/sound_service.dart';
import '../theme/app_theme.dart';

/// Simple math gate protecting Parent Screen and Reset Progress from
/// accidental taps by young children.
class ParentGateDialog extends StatefulWidget {
  final String title;
  final String subtitle;

  const ParentGateDialog({
    super.key,
    this.title = 'Parents Only 🔒',
    this.subtitle = 'Please solve this quick sum to continue:',
  });

  static Future<bool> show(
    BuildContext context, {
    String title = 'Parents Only 🔒',
    String subtitle = 'Please solve this quick sum to continue:',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => ParentGateDialog(title: title, subtitle: subtitle),
    );
    return result == true;
  }

  @override
  State<ParentGateDialog> createState() => _ParentGateDialogState();
}

class _ParentGateDialogState extends State<ParentGateDialog> {
  late final int _a;
  late final int _b;
  late final int _answer;
  late final List<int> _choices;
  String? _error;

  @override
  void initState() {
    super.initState();
    final rng = Random();
    _a = 6 + rng.nextInt(6); // 6..11
    _b = 4 + rng.nextInt(5); // 4..8
    _answer = _a + _b;
    final set = <int>{_answer};
    while (set.length < 4) {
      final offset = rng.nextInt(7) - 3;
      final candidate = _answer + offset;
      if (candidate > 0) set.add(candidate);
    }
    _choices = set.toList()..shuffle(rng);
  }

  void _pick(int value) {
    if (value == _answer) {
      SoundService.instance.playTap();
      Navigator.of(context).pop(true);
    } else {
      SoundService.instance.playRetry();
      setState(() => _error = 'Oops, try again!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      backgroundColor: AppColors.background,
      title: Text(
        widget.title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w900,
          color: AppColors.textDark,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.parent.withValues(alpha: 0.3), width: 2),
            ),
            child: Text(
              '$_a + $_b = ?',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: AppColors.textDark,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: _choices.map((c) {
              return SizedBox(
                width: 96,
                height: 52,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.parent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () => _pick(c),
                  child: Text(
                    '$c',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(
              _error!,
              style: const TextStyle(
                color: AppColors.retry,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
