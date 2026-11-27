import 'package:material_ui/material_ui.dart';

import '../screens/notes_home_screen.dart';
import '../theme/app_colors.dart';

class _MultiNote {
  const _MultiNote({
    required this.title,
    required this.category,
    required this.categoryIcon,
    required this.categoryColor,
    required this.background,
    required this.body,
    required this.time,
    this.bodyMaxLines = 3,
    this.imageIcon,
    this.imageHeight = 96,
    this.checklist = const [],
    this.footerTag,
    this.footerTagBackground,
    this.footerTagColor,
    this.footerIcon,
    this.footerIconColor,
  });

  final String title;
  final String category;
  final IconData categoryIcon;
  final Color categoryColor;
  final Color background;
  final String body;
  final int bodyMaxLines;
  final IconData? imageIcon;
  final double imageHeight;
  final List<(bool, String)> checklist;
  final String time;
  final String? footerTag;
  final Color? footerTagBackground;
  final Color? footerTagColor;
  final IconData? footerIcon;
  final Color? footerIconColor;
}

class MultiSelectScreen extends StatefulWidget {
  const MultiSelectScreen({super.key});

  @override
  State<MultiSelectScreen> createState() => _MultiSelectScreenState();
}

class _MultiSelectScreenState extends State<MultiSelectScreen> {
  final Set<String> _selected = {
    'Weekend Farmers Market',
    'Morning Rituals',
    'Design Inspiration',
  };

  List<_MultiNote> get _notes => [
    _MultiNote(
      title: 'Weekend Farmers Market',
      category: 'Groceries',
      categoryIcon: Icons.local_florist,
      categoryColor: AppColors.onSecondaryFixedVariant,
      background: AppColors.secondaryFixed,
      body: 'Fresh sourdough bread, heirloom tomatoes, cold pressed apple cider & lavender bunch for desk.',
      time: '9:42 AM',
      imageIcon: Icons.local_florist,
      footerIcon: Icons.sell,
      footerIconColor: AppColors.onSecondaryFixedVariant,
      footerTag: 'Food',
      footerTagColor: AppColors.onSecondaryFixedVariant,
    ),
    _MultiNote(
      title: 'Morning Rituals',
      category: 'Routine',
      categoryIcon: Icons.checklist,
      categoryColor: AppColors.primaryContainer,
      background: AppColors.onTertiaryContainer,
      body: '',
      time: '7:15 AM',
      checklist: const [
        (true, '10-min sunlight walk'),
        (true, 'Hydrate with electrolytes'),
        (false, 'Breathe & stretch'),
      ],
      footerTag: '2/3 Done',
      footerTagBackground: AppColors.primaryFixed,
      footerTagColor: AppColors.onPrimaryFixed,
    ),
    _MultiNote(
      title: 'Book Club Picks',
      category: 'Reading',
      categoryIcon: Icons.menu_book,
      categoryColor: AppColors.tertiary,
      background: AppColors.surfaceContainerHigh,
      body: '',
      time: 'Yesterday',
      checklist: const [
        (true, 'Tomorrow, and Tomorrow'),
        (false, 'Piranesi'),
        (false, 'Klara and the Sun'),
      ],
      footerTag: 'Books',
      footerTagBackground: AppColors.surfaceContainer,
      footerTagColor: AppColors.onSurfaceVariant,
    ),
    _MultiNote(
      title: 'Design Inspiration',
      category: 'Work',
      categoryIcon: Icons.brush,
      categoryColor: AppColors.secondary,
      background: AppColors.surfaceContainerLowest,
      body: 'Focus on organic tactile materials, tactile ceramic surfaces & airy generous white spaces.',
      bodyMaxLines: 2,
      time: 'May 16',
      imageIcon: Icons.brush,
      imageHeight: 128,
      footerIcon: Icons.link,
      footerIconColor: AppColors.primary,
      footerTag: 'Moodboard',
      footerTagColor: AppColors.primary,
    ),
    _MultiNote(
      title: 'Private Journal',
      category: 'Reflect',
      categoryIcon: Icons.lock,
      categoryColor: AppColors.primary,
      background: AppColors.surfaceContainerLow,
      body: 'Quiet morning by the bay window. Watching early fog disperse over the cedar ridge while sipping mint tea. Noticing how stillness resets creative impulses.',
      bodyMaxLines: 4,
      time: 'May 14',
      footerIcon: Icons.favorite,
      footerIconColor: AppColors.onSurfaceVariant,
    ),
    _MultiNote(
      title: 'Iced Matcha Latte',
      category: 'Recipe',
      categoryIcon: Icons.coffee,
      categoryColor: AppColors.secondary,
      background: AppColors.secondaryFixed.withValues(alpha: 0.5),
      body: 'Whisk 2g ceremonial Uji matcha powder with 60ml warm water (75°C) until frothy. Pour over glass filled with ice, add 180ml oat milk and honey drizzle.',
      time: 'May 11',
      footerTag: 'Drinks',
      footerTagBackground: AppColors.secondaryFixed,
      footerTagColor: AppColors.onSecondaryFixed,
    ),
  ];

  void _showComingSoon(String label) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$label will be added soon')));
  }

  void _openNotesHome() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const NotesHomeScreen()),
    );
  }

  void _toggleNote(String title) {
    setState(() {
      if (_selected.contains(title)) {
        _selected.remove(title);
      } else {
        _selected.add(title);
      }
    });
  }

  void _clearSelection() {
    setState(() => _selected.clear());
  }

  @override
  Widget build(BuildContext context) {
    final notes = _notes;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _MultiSelectHeader(
        onMenu: _openNotesHome,
        onSearch: () => _showComingSoon('Search'),
      ),
      bottomNavigationBar: _MultiSelectBottomNav(onSelect: _showComingSoon),
      body: Stack(
        children: [
          Column(
            children: [
              _ContextualActionBar(
                count: _selected.length,
                onCancel: _clearSelection,
                onAction: _showComingSoon,
              ),
              Expanded(
                child: SingleChildScrollView(
                  key: const Key('multi_select_scroll'),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 104),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _FilterChips(),
                      const SizedBox(height: 16),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          const gap = 16.0;
                          final columnWidth = (constraints.maxWidth - gap) / 2;
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: columnWidth,
                                child: _NoteColumn(
                                  notes: [notes[0], notes[2], notes[4]],
                                  selected: _selected,
                                  onToggle: _toggleNote,
                                ),
                              ),
                              const SizedBox(width: gap),
                              SizedBox(
                                width: columnWidth,
                                child: _NoteColumn(
                                  notes: [notes[1], notes[3], notes[5]],
                                  selected: _selected,
                                  onToggle: _toggleNote,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: _SelectionDock(
              count: _selected.length,
              onMove: () => _showComingSoon('Move to'),
              onShare: () => _showComingSoon('Share'),
            ),
          ),
        ],
      ),
    );
  }
}

class _MultiSelectHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const _MultiSelectHeader({required this.onMenu, required this.onSearch});

  final VoidCallback onMenu;
  final VoidCallback onSearch;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.88),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            IconButton(
              key: const Key('multi_menu_button'),
              icon: const Icon(Icons.menu, color: AppColors.onSurface),
              tooltip: 'Open drawer',
              onPressed: onMenu,
            ),
            const SizedBox(width: 4),
            const Expanded(
              child: Text(
                'Multi Select Mode',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20,
                  height: 1.27,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                  color: AppColors.onSurface,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(
                Icons.search,
                size: 22,
                color: AppColors.onSurfaceVariant,
              ),
              tooltip: 'Search notes',
              onPressed: onSearch,
            ),
            const SizedBox(width: 4),
            Container(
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
          ],
        ),
      ),
    );
  }
}

class _ContextualActionBar extends StatelessWidget {
  const _ContextualActionBar({
    required this.count,
    required this.onCancel,
    required this.onAction,
  });

  final int count;
  final VoidCallback onCancel;
  final ValueChanged<String> onAction;

  static const _actions = <(String, String, IconData)>[
    ('pin', 'Pin notes', Icons.push_pin),
    ('recolor', 'Change color', Icons.palette),
    ('archive', 'Archive notes', Icons.archive),
    ('delete', 'Move to trash', Icons.delete),
    ('more', 'More options', Icons.more_vert),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      color: AppColors.primary,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            IconButton(
              key: const Key('cab_close'),
              icon: const Icon(Icons.close, color: AppColors.onPrimary),
              tooltip: 'Cancel selection',
              onPressed: onCancel,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                '$count selected',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20,
                  height: 1.3,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                  color: AppColors.onPrimary,
                ),
              ),
            ),
            for (final action in _actions)
              IconButton(
                key: Key('cab_${action.$1}'),
                icon: Icon(action.$3, size: 22, color: AppColors.onPrimary),
                tooltip: action.$2,
                onPressed: () => onAction(action.$2),
              ),
          ],
        ),
      ),
    );
  }
}

class _FilterChips extends StatefulWidget {
  const _FilterChips();

  @override
  State<_FilterChips> createState() => _FilterChipsState();
}

class _FilterChipsState extends State<_FilterChips> {
  String _selected = 'All';

  static const _chips = <(String, String?)>[
    ('All', '18'),
    ('Pinned', null),
    ('Checklists', null),
    ('Reminders', null),
    ('Personal', null),
  ];

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.7,
      child: SingleChildScrollView(
        key: const Key('multi_filter_scroll'),
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final chip in _chips) ...[
              if (chip.$1 != _chips.first.$1) const SizedBox(width: 8),
              _FilterChip(
                label: chip.$1,
                badge: chip.$2,
                selected: chip.$1 == _selected,
                onTap: () => setState(() => _selected = chip.$1),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badge,
  });

  final String label;
  final String? badge;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.primaryContainer
          : AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(16),
      elevation: selected ? 1 : 0,
      child: InkWell(
        key: Key('multi_filter_${label.toLowerCase()}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: selected
                      ? AppColors.onPrimary
                      : AppColors.onSurfaceVariant,
                ),
              ),
              if (badge != null) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.onPrimary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badge!,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.onPrimary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NoteColumn extends StatelessWidget {
  const _NoteColumn({
    required this.notes,
    required this.selected,
    required this.onToggle,
  });

  final List<_MultiNote> notes;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final note in notes) ...[
          _MultiSelectCard(
            note: note,
            selected: selected.contains(note.title),
            onTap: () => onToggle(note.title),
          ),
          if (note != notes.last) const SizedBox(height: 16),
        ],
      ],
    );
  }
}

class _MultiSelectCard extends StatelessWidget {
  const _MultiSelectCard({
    required this.note,
    required this.selected,
    required this.onTap,
  });

  final _MultiNote note;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: Key('note_card_${note.title}'),
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: note.background,
              borderRadius: BorderRadius.circular(16),
              border: selected
                  ? Border.all(color: AppColors.primary, width: 3)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: selected
                      ? const Color(0x1A0A1F1C)
                      : const Color(0x0D1A2E2B),
                  blurRadius: selected ? 8 : 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 24),
                  child: Row(
                    children: [
                      Icon(
                        note.categoryIcon,
                        size: 16,
                        color: note.categoryColor,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          note.category.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.33,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.7,
                            color: note.categoryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(right: 24),
                  child: Text(
                    note.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.3,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.1,
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
                if (note.imageIcon != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    height: note.imageHeight,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          note.background.withValues(alpha: 0.5),
                          AppColors.surfaceContainerLowest.withValues(
                            alpha: 0.6,
                          ),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      note.imageIcon,
                      size: 40,
                      color: AppColors.primary.withValues(alpha: 0.35),
                    ),
                  ),
                ],
                if (note.body.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    note.body,
                    maxLines: note.bodyMaxLines,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
                if (note.checklist.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      for (final item in note.checklist) ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              item.$1
                                  ? Icons.check_box
                                  : Icons.check_box_outline_blank,
                              size: 18,
                              color: item.$1
                                  ? AppColors.primaryContainer
                                  : AppColors.primary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                item.$2,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.43,
                                  color: item.$1
                                      ? AppColors.onSurfaceVariant
                                      : AppColors.onSurface,
                                  decoration: item.$1
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  fontWeight: item.$1
                                      ? FontWeight.w400
                                      : FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                      ],
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      note.time,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    if (note.footerTag != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: note.footerTagBackground != null
                            ? BoxDecoration(
                                color: note.footerTagBackground,
                                borderRadius: BorderRadius.circular(8),
                              )
                            : null,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (note.footerIcon != null) ...[
                              Icon(
                                note.footerIcon,
                                size: 14,
                                color:
                                    note.footerIconColor ?? note.footerTagColor,
                              ),
                              const SizedBox(width: 4),
                            ],
                            Text(
                              note.footerTag!,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color:
                                    note.footerTagColor ??
                                    AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      )
                    else if (note.footerIcon != null)
                      Icon(
                        note.footerIcon,
                        size: 16,
                        color:
                            note.footerIconColor ?? AppColors.onSurfaceVariant,
                      ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: _SelectionIndicator(selected: selected),
          ),
        ],
      ),
    );
  }
}

class _SelectionIndicator extends StatelessWidget {
  const _SelectionIndicator({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primary
            : AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
        shape: BoxShape.circle,
        border: selected
            ? null
            : Border.all(
                color: AppColors.outlineVariant.withValues(alpha: 0.6),
              ),
        boxShadow: selected
            ? const [
                BoxShadow(
                  color: Color(0x400A1F1C),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: selected
          ? const Icon(Icons.check, size: 16, color: AppColors.onPrimary)
          : Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
            ),
    );
  }
}

class _SelectionDock extends StatelessWidget {
  const _SelectionDock({
    required this.count,
    required this.onMove,
    required this.onShare,
  });

  final int count;
  final VoidCallback onMove;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.inverseSurface,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: Color(0x400A1F1C),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$count items chosen',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.inverseOnSurface,
              ),
            ),
          ),
          Material(
            color: AppColors.primaryContainer,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              key: const Key('dock_move_to'),
              onTap: onMove,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.folder_copy,
                      size: 16,
                      color: AppColors.onPrimaryContainer,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Move to',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            key: const Key('dock_share'),
            onTap: onShare,
            child: const SizedBox(
              width: 32,
              height: 32,
              child: Icon(
                Icons.share,
                size: 18,
                color: AppColors.inverseOnSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MultiSelectBottomNav extends StatelessWidget {
  const _MultiSelectBottomNav({required this.onSelect});

  final ValueChanged<String> onSelect;

  static const _items = <(String, IconData)>[
    ('Notes', Icons.description),
    ('Reminders', Icons.notifications),
    ('Calendar', Icons.calendar_month),
    ('Archive', Icons.archive),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.94),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A1A2E2B),
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          for (final item in _items)
            Expanded(
              child: InkWell(
                key: Key('multi_nav_${item.$1}'),
                onTap: () => onSelect(item.$1),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.$2, size: 24, color: AppColors.onSurfaceVariant),
                    const SizedBox(height: 2),
                    Text(
                      item.$1,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.onSurfaceVariant,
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
