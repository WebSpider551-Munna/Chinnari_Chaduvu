import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../services/progress_service.dart';
import '../theme/app_theme.dart';

/// Displays a 7-day learning activity bar chart, weekly quiz totals, and a
/// one-tap Export Summary action (copies formatted report to clipboard).
class WeeklySummaryCard extends StatelessWidget {
  final ProgressService progressService;

  const WeeklySummaryCard({super.key, required this.progressService});

  String _dayShortLabel(String ymd) {
    final dt = DateTime.tryParse(ymd);
    if (dt == null) return '';
    const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return labels[dt.weekday - 1];
  }

  Future<void> _exportReport(BuildContext context) async {
    final report = progressService.buildParentSummaryReport();
    await Clipboard.setData(ClipboardData(text: report));
    if (!context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'Summary Copied! 📋',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        content: SingleChildScrollView(
          child: SelectableText(
            report,
            style: const TextStyle(fontSize: 13, height: 1.45),
          ),
        ),
        actions: [
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = progressService.last7DaysActivity();
    final totalWeekQuizzes = progressService.quizzesThisWeek();
    final activeDays = progressService.activeDaysThisWeek();
    final maxCount = days.fold<int>(
      1,
      (prev, e) => e.value > prev ? e.value : prev,
    );

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.blueGrey.shade100, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Weekly Summary',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textDark,
                ),
              ),
              TextButton.icon(
                onPressed: () => _exportReport(context),
                icon: const Icon(Icons.ios_share_rounded, size: 18),
                label: const Text('Export'),
              ),
            ],
          ),
          Text(
            '$totalWeekQuizzes quiz${totalWeekQuizzes == 1 ? '' : 'zes'} across $activeDays/7 active day${activeDays == 1 ? '' : 's'}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 112,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: days.map((entry) {
                final count = entry.value;
                final barHeight =
                    count == 0 ? 8.0 : (16.0 + (count / maxCount) * 58.0);
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        count > 0 ? '$count' : '',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 240),
                        width: 24,
                        height: barHeight,
                        decoration: BoxDecoration(
                          color: count > 0
                              ? AppColors.primary
                              : Colors.amber.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _dayShortLabel(entry.key),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
