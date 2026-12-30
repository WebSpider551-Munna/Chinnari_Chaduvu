import 'package:material_ui/material_ui.dart';

import '../models/profile.dart';
import '../models/topic.dart';
import '../services/progress_service.dart';
import '../theme/app_theme.dart';

/// Multi-child profile management card inside Parent Screen (switch, add, delete).
class ParentProfilesCard extends StatelessWidget {
  final ProgressService progressService;

  const ParentProfilesCard({super.key, required this.progressService});

  Future<void> _showAddProfileDialog(BuildContext context) async {
    final nameController = TextEditingController();
    String selectedAvatar = ChildProfile.avatarChoices[1];
    String selectedClass = ClassLevels.ukg;

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            'Add Child Profile',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Child Name',
                    hintText: 'e.g. Ananya, Aarav',
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Pick Avatar',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ChildProfile.avatarChoices.map((emoji) {
                    final active = selectedAvatar == emoji;
                    return GestureDetector(
                      onTap: () =>
                          setStateDialog(() => selectedAvatar = emoji),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.primary.withValues(alpha: 0.22)
                              : Colors.grey.shade100,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: active
                                ? AppColors.primary
                                : Colors.transparent,
                            width: 2.5,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            emoji,
                            style: const TextStyle(fontSize: 24),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Default Class',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Row(
                  children: ClassLevels.selectable.map((level) {
                    final active = selectedClass == level;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: level == ClassLevels.ukg ? 6 : 0,
                          left: level == ClassLevels.class1 ? 6 : 0,
                        ),
                        child: ChoiceChip(
                          label: Center(child: Text(level)),
                          selected: active,
                          onSelected: (_) =>
                              setStateDialog(() => selectedClass = level),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );

    final rawName = nameController.text.trim();
    nameController.dispose();
    if (created == true) {
      await progressService.addProfile(
        name: rawName.isEmpty ? 'Buddy ${progressService.profiles.length + 1}' : rawName,
        avatarEmoji: selectedAvatar,
        defaultClass: selectedClass,
      );
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    ChildProfile profile,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          'Remove ${profile.name}?',
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        content: const Text(
          'This removes this local child profile and its saved stars/streaks from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.retry),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await progressService.deleteProfile(profile.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profiles = progressService.profiles;
    final activeId = progressService.activeProfileId;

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
                'Child Profiles',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textDark,
                ),
              ),
              TextButton.icon(
                onPressed: () => _showAddProfileDialog(context),
                icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
                label: const Text('Add Child'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ...profiles.map((p) {
            final isActive = p.id == activeId;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: isActive
                    ? AppColors.primary.withValues(alpha: 0.12)
                    : AppColors.background,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: isActive ? AppColors.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  onTap: () => progressService.switchProfile(p.id),
                  leading: Text(
                    p.avatarEmoji,
                    style: const TextStyle(fontSize: 28),
                  ),
                  title: Text(
                    p.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    '${p.defaultClass}${isActive ? ' • Active' : ''}',
                    style: const TextStyle(fontSize: 13),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isActive)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.primary,
                        ),
                      if (profiles.length > 1)
                        IconButton(
                          tooltip: 'Remove profile',
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: AppColors.retry,
                          ),
                          onPressed: () => _confirmDelete(context, p),
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
