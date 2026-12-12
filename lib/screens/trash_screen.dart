import 'package:material_ui/material_ui.dart';

import '../screens/edit_profile_screen.dart';
import '../screens/search_screen.dart';
import '../theme/app_colors.dart';

class TrashScreen extends StatefulWidget {
  const TrashScreen({super.key});

  @override
  State<TrashScreen> createState() => _TrashScreenState();
}

enum _EmptyMode { restored, emptied }

class _TrashNote {
  const _TrashNote({
    required this.id,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.background,
    required this.daysLeft,
    required this.deletedAgo,
    this.urgent = false,
    this.body,
    this.checklist,
  });

  final String id;
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color background;
  final String daysLeft;
  final String deletedAgo;
  final bool urgent;
  final String? body;
  final List<(bool, String)>? checklist;
}

final List<_TrashNote> _initialNotes = <_TrashNote>[
  _TrashNote(
    id: 'card-1',
    title: 'Q2 Marketing Campaign Draft',
    icon: Icons.edit_note,
    iconColor: AppColors.onSecondaryFixedVariant.withValues(alpha: 0.7),
    background: AppColors.secondaryFixed.withValues(alpha: 0.35),
    daysLeft: '27 days left',
    deletedAgo: 'Deleted 3 days ago',
    body:
        'Outline influencer outreach, product hunt teaser video, newsletter copy and promotional discount vouchers for summer launch partners...',
  ),
  _TrashNote(
    id: 'card-2',
    title: 'Apartment Hunt Checklist',
    icon: Icons.checklist,
    iconColor: AppColors.tertiary,
    background: AppColors.tertiaryFixed.withValues(alpha: 0.4),
    daysLeft: '22 days left',
    deletedAgo: 'Deleted 8 days ago',
    checklist: const [
      (true, 'Check water pressure in shower'),
      (false, 'Natural light facing south'),
      (false, 'Laundry in unit or designated basement locker'),
    ],
  ),
  _TrashNote(
    id: 'card-3',
    title: 'Book Recommendations from Sarah',
    icon: Icons.menu_book,
    iconColor: AppColors.onErrorContainer.withValues(alpha: 0.7),
    background: AppColors.errorContainer.withValues(alpha: 0.3),
    daysLeft: '16 days left',
    deletedAgo: 'Deleted 14 days ago',
    body:
        'The Psychology of Money, Tomorrow and Tomorrow and Tomorrow, Klara and the Sun, and The Remains of the Day.',
  ),
  _TrashNote(
    id: 'card-4',
    title: 'Weekend Garden Chores',
    icon: Icons.yard,
    iconColor: AppColors.primary,
    background: AppColors.primaryFixed.withValues(alpha: 0.35),
    daysLeft: '12 days left',
    deletedAgo: 'Deleted 18 days ago',
    urgent: true,
    body:
        'Prune the hydrangeas along the northern fence, add cedar mulch to strawberry beds, tighten support stakes for heirloom tomatoes.',
  ),
];

class _TrashScreenState extends State<TrashScreen> {
  late final List<_TrashNote> _notes = List<_TrashNote>.of(_initialNotes);
  _EmptyMode _emptyMode = _EmptyMode.restored;

  void _showToast(String message, {VoidCallback? onUndo}) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.inverseSurface,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        duration: const Duration(seconds: 4),
        content: Row(
          children: [
            Icon(
              onUndo == null ? Icons.delete_forever : Icons.check_circle,
              size: 20,
              color: AppColors.primaryFixed,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.57,
                  color: AppColors.inverseOnSurface,
                ),
              ),
            ),
          ],
        ),
        action: onUndo == null
            ? null
            : SnackBarAction(
                label: 'UNDO',
                textColor: AppColors.primaryFixed,
                onPressed: onUndo,
              ),
      ),
    );
  }

  void _restoreAt(int index) {
    final note = _notes[index];
    setState(() {
      _notes.removeAt(index);
      if (_notes.isEmpty) _emptyMode = _EmptyMode.restored;
    });
    _showToast(
      "'${note.title}' restored to notes",
      onUndo: () => setState(
        () => _notes.insert(index.clamp(0, _notes.length), note),
      ),
    );
  }

  void _deleteAt(int index) {
    final note = _notes[index];
    setState(() {
      _notes.removeAt(index);
      if (_notes.isEmpty) _emptyMode = _EmptyMode.emptied;
    });
    _showToast("Permanently deleted '${note.title}'");
  }

  void _restoreAll() {
    if (_notes.isEmpty) return;
    setState(() {
      _notes.clear();
      _emptyMode = _EmptyMode.restored;
    });
    _showToast('All notes restored to Sanctuary');
  }

  Future<void> _confirmEmptyTrash() async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: AppColors.onBackground.withValues(alpha: 0.4),
      builder: (context) => _EmptyTrashDialog(count: _notes.length),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _notes.clear();
      _emptyMode = _EmptyMode.emptied;
    });
    _showToast('Trash emptied successfully');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _TrashHeader(
        onBack: () => Navigator.of(context).maybePop(),
        onSearch: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const SearchScreen()),
        ),
        onMore: () => _showToast('More options coming soon'),
        onAvatar: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const EditProfileScreen()),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildPolicyBanner(),
              const SizedBox(height: 16),
              _buildSubBar(),
              const SizedBox(height: 12),
              if (_notes.isEmpty)
                _EmptyTrashState(mode: _emptyMode)
              else
                for (final note in _notes)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _TrashCard(
                      note: note,
                      onRestore: () => _restoreAt(_notes.indexOf(note)),
                      onDelete: () => _deleteAt(_notes.indexOf(note)),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPolicyBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondaryFixed.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.auto_delete,
                  size: 20,
                  color: AppColors.secondary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Auto-deletion policy',
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.375,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryFixed,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${_notes.length} items',
                            style: const TextStyle(
                              fontSize: 11,
                              height: 1.27,
                              letterSpacing: 0.33,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSecondaryFixed,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Items stay in the trash for 30 days before being permanently cleared from your sanctuary.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.schedule, size: 16, color: AppColors.secondary),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Automatic countdown active',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.33,
                    letterSpacing: 0.24,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _PillButton(
                icon: Icons.delete_sweep,
                label: 'Empty Trash',
                foreground: AppColors.error,
                background: AppColors.surfaceContainerHighest,
                onTap: _notes.isEmpty ? null : _confirmEmptyTrash,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          const Text(
            'Recently Trashed',
            style: TextStyle(
              fontSize: 14,
              height: 1.43,
              letterSpacing: 0.14,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.outlineVariant,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Sorted by date deleted',
              style: TextStyle(
                fontSize: 11,
                height: 1.27,
                letterSpacing: 0.33,
                color: AppColors.outline,
              ),
            ),
          ),
          InkWell(
            onTap: _restoreAll,
            borderRadius: BorderRadius.circular(999),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.restore_page, size: 16, color: AppColors.primary),
                  SizedBox(width: 4),
                  Text(
                    'Restore all',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.33,
                      letterSpacing: 0.24,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrashHeader extends StatelessWidget implements PreferredSizeWidget {
  const _TrashHeader({
    required this.onBack,
    required this.onSearch,
    required this.onMore,
    required this.onAvatar,
  });

  final VoidCallback onBack;
  final VoidCallback onSearch;
  final VoidCallback onMore;
  final VoidCallback onAvatar;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface.withValues(alpha: 0.8),
      padding: EdgeInsets.only(top: MediaQuery.viewPaddingOf(context).top),
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              IconButton(
                onPressed: onBack,
                tooltip: 'Go back',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
              ),
              const SizedBox(width: 4),
              const Expanded(
                child: Text(
                  'Trash',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 20,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
              IconButton(
                onPressed: onSearch,
                tooltip: 'Search notes',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.search, color: AppColors.onSurface),
              ),
              IconButton(
                onPressed: onMore,
                tooltip: 'More options',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.more_vert, color: AppColors.onSurface),
              ),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: onAvatar,
                child: Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 18,
                    color: AppColors.onPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrashCard extends StatelessWidget {
  const _TrashCard({
    required this.note,
    required this.onRestore,
    required this.onDelete,
  });

  final _TrashNote note;
  final VoidCallback onRestore;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final badgeColor = note.urgent ? AppColors.error : AppColors.secondary;
    final badgeTextColor =
        note.urgent ? AppColors.error : AppColors.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: note.background,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(note.icon, size: 18, color: note.iconColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  note.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.375,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0D1A2E2B),
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      note.urgent
                          ? Icons.hourglass_bottom
                          : Icons.hourglass_top,
                      size: 13,
                      color: badgeColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      note.daysLeft,
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.27,
                        letterSpacing: 0.33,
                        fontWeight: FontWeight.w600,
                        color: badgeTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (note.checklist != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final item in note.checklist!)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: _ChecklistLine(checked: item.$1, text: item.$2),
                  ),
              ],
            )
          else
            Text(
              note.body ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                height: 1.57,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: AppColors.outline,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    note.deletedAgo,
                    style: const TextStyle(
                      fontSize: 11,
                      height: 1.27,
                      letterSpacing: 0.33,
                      color: AppColors.outline,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _PillButton(
                    icon: Icons.settings_backup_restore,
                    label: 'Restore',
                    foreground: AppColors.primary,
                    background: AppColors.surfaceContainerLowest,
                    onTap: onRestore,
                  ),
                  const SizedBox(width: 8),
                  _PillButton(
                    icon: Icons.delete_forever,
                    label: 'Delete',
                    foreground: AppColors.error,
                    background: AppColors.surfaceContainerLowest,
                    onTap: onDelete,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChecklistLine extends StatelessWidget {
  const _ChecklistLine({required this.checked, required this.text});

  final bool checked;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.8,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 16,
            height: 16,
            margin: const EdgeInsets.only(top: 1),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(6),
            ),
            child: checked
                ? const Icon(Icons.check, size: 13, color: AppColors.primary)
                : null,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                height: 1.5,
                color: AppColors.onSurfaceVariant,
                decoration: checked ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.icon,
    required this.label,
    required this.foreground,
    required this.background,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color foreground;
  final Color background;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(999),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: foreground),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.33,
                  letterSpacing: 0.24,
                  fontWeight: FontWeight.w600,
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyTrashState extends StatelessWidget {
  const _EmptyTrashState({required this.mode});

  final _EmptyMode mode;

  @override
  Widget build(BuildContext context) {
    final restored = mode == _EmptyMode.restored;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 64, horizontal: 16),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: Icon(
              restored ? Icons.recycling : Icons.delete_outline,
              size: 32,
              color: restored ? AppColors.primary : AppColors.outline,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Trash is empty',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              height: 1.33,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Text(
              restored
                  ? 'Every thought has found its way back into your notes.'
                  : 'No discarded thoughts here. Your sanctuary is clean and tidy.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                height: 1.5,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyTrashDialog extends StatelessWidget {
  const _EmptyTrashDialog({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surfaceContainerLowest,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.errorContainer.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.delete_forever,
                size: 28,
                color: AppColors.error,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Empty trash completely?',
              style: TextStyle(
                fontSize: 18,
                height: 1.33,
                fontWeight: FontWeight.w600,
                color: AppColors.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'All $count notes in your trash will be permanently wiped. This action cannot be reversed.',
              style: const TextStyle(
                fontSize: 14,
                height: 1.57,
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: AppColors.onError,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  child: const Text(
                    'Empty Trash',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
