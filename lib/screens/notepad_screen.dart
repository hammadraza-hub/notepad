import 'package:material_ui/material_ui.dart';

<<<<<<< HEAD
import '../screens/calendar_screen.dart';
import '../screens/edit_profile_screen.dart';
import '../screens/multi_select_screen.dart';
import '../screens/note_editor_checklist_screen.dart';
import '../screens/note_editor_text_screen.dart';
import '../screens/note_unlock_screen.dart';
import '../screens/notes_home_screen.dart';
import '../screens/search_screen.dart';
import '../screens/settings_screen.dart';
=======
import '../screens/multi_select_screen.dart';
import '../screens/notes_home_screen.dart';
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
import '../theme/app_colors.dart';

enum _NoteFilter { all, pinned, checklists, reminders }

extension _NoteFilterLabel on _NoteFilter {
  String get label => switch (this) {
    _NoteFilter.all => 'All',
    _NoteFilter.pinned => 'Pinned',
    _NoteFilter.checklists => 'Checklists',
    _NoteFilter.reminders => 'Reminders',
  };
}

class _Note {
  const _Note({
    required this.title,
    required this.background,
    required this.titleColor,
    required this.bodyColor,
    this.body,
    this.time = '',
    this.timeColor,
    this.trailingIcons = const [],
    this.iconColor,
    this.pinned = false,
    this.checklist = false,
    this.reminder = false,
    this.checklistItems = const [],
  });

  final String title;
  final String? body;
  final String time;
  final Color background;
  final Color titleColor;
  final Color bodyColor;
  final Color? timeColor;
  final List<IconData> trailingIcons;
  final Color? iconColor;
  final bool pinned;
  final bool checklist;
  final bool reminder;
  final List<String> checklistItems;
}

class NotepadScreen extends StatefulWidget {
  const NotepadScreen({super.key});

  @override
  State<NotepadScreen> createState() => _NotepadScreenState();
}

class _NotepadScreenState extends State<NotepadScreen> {
  bool _isGrid = true;
  _NoteFilter _filter = _NoteFilter.all;
  final Set<String> _checkedItems = {'10-min stretch', 'Brew pour-over'};

  List<_Note> get _notes => [
    _Note(
      title: 'Weekend Farmers Market',
      body: 'Pick up fresh sourdough, honeycrisp apples, heirloom tomatoes, and a bouquet of sunflowers for the kitchen table.',
      time: 'Today, 9:40 AM',
      background: AppColors.secondaryFixed,
      titleColor: AppColors.onSecondaryFixed,
      bodyColor: AppColors.onSecondaryFixedVariant,
      timeColor: AppColors.onSecondaryFixedVariant.withValues(alpha: 0.8),
      trailingIcons: const [Icons.push_pin],
      iconColor: AppColors.onSecondaryFixedVariant,
      pinned: true,
    ),
    _Note(
      title: 'Morning Rituals',
      time: 'Yesterday',
      background: AppColors.primaryFixed,
      titleColor: AppColors.onPrimaryFixed,
      bodyColor: AppColors.onPrimaryFixed,
      timeColor: AppColors.onPrimaryFixedVariant.withValues(alpha: 0.8),
      trailingIcons: const [Icons.notifications, Icons.push_pin],
      iconColor: AppColors.onPrimaryFixedVariant,
      pinned: true,
      checklist: true,
      reminder: true,
      checklistItems: const [
        '10-min stretch',
        'Brew pour-over',
        'Write 3 gratitudes',
      ],
    ),
    _Note(
      title: 'Book Club Picks',
      body: '1. Tomorrow, and Tomorrow, and Tomorrow. 2. Klara and the Sun. 3. The Creative Act by Rick Rubin.',
      time: 'Oct 14',
      background: AppColors.errorContainer,
      titleColor: AppColors.onErrorContainer,
      bodyColor: AppColors.onErrorContainer.withValues(alpha: 0.9),
      timeColor: AppColors.onErrorContainer.withValues(alpha: 0.75),
      trailingIcons: const [Icons.notifications],
      iconColor: AppColors.onErrorContainer.withValues(alpha: 0.8),
      reminder: true,
    ),
    _Note(
      title: 'Private Journal',
      body: 'Reflections on slowing down this autumn. Taking evening walks without headphones has been so grounding.',
      time: 'Oct 12',
      background: AppColors.tertiaryFixed,
      titleColor: AppColors.onTertiaryFixed,
      bodyColor: AppColors.onTertiaryFixedVariant,
      timeColor: AppColors.onTertiaryFixedVariant.withValues(alpha: 0.8),
      trailingIcons: const [Icons.lock],
      iconColor: AppColors.onTertiaryFixedVariant,
    ),
    _Note(
      title: 'Design Inspiration',
      body: 'Soft tactile elevation, warm paper surfaces, and generous rounded corners make digital tools feel human.',
      time: 'Oct 10',
      background: AppColors.surfaceContainerLowest,
      titleColor: AppColors.onSurface,
      bodyColor: AppColors.onSurfaceVariant,
      timeColor: AppColors.outline,
    ),
    _Note(
      title: 'Iced Matcha Latte',
      body: '2 tsp ceremonial matcha, 60ml warm water whisked frothy, pour over ice and oat milk with a touch of honey.',
      time: 'Oct 8',
      background: AppColors.secondaryFixedDim,
      titleColor: AppColors.onSecondaryFixed,
      bodyColor: AppColors.onSecondaryFixedVariant,
      timeColor: AppColors.onSecondaryFixedVariant.withValues(alpha: 0.8),
      trailingIcons: const [Icons.notifications],
      iconColor: AppColors.onSecondaryFixedVariant,
      reminder: true,
    ),
  ];

  void _showComingSoon(String label) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$label will be added soon')));
  }

  void _openNotesHome(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const NotesHomeScreen()),
    );
  }

  void _openMultiSelect(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const MultiSelectScreen()),
    );
  }

<<<<<<< HEAD
  void _openEditProfile(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const EditProfileScreen()),
    );
  }

  void _openSettings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const SettingsScreen()),
    );
  }

  void _openSearch(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const SearchScreen()),
    );
  }

  void _openCalendar(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const CalendarScreen()),
    );
  }

  void _openTextEditor(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const NoteEditorTextScreen()),
    );
  }

  void _openChecklistEditor(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => const NoteEditorChecklistScreen(),
      ),
    );
  }

  Future<void> _openNote(BuildContext context, _Note note) async {
    if (note.title == 'Private Journal') {
      final unlocked = await Navigator.of(context).push<bool>(
        MaterialPageRoute<bool>(builder: (context) => const NoteUnlockScreen()),
      );
      if (!context.mounted || unlocked != true) return;
      _openTextEditor(context);
      return;
    }
    if (note.checklist) {
      _openChecklistEditor(context);
      return;
    }
    _openTextEditor(context);
  }

  void _handleBottomNav(String label) {
    if (label == 'Settings') {
      _openSettings(context);
      return;
    }
    if (label == 'Reminders') {
      _openCalendar(context);
      return;
    }
    _showComingSoon(label);
  }

=======
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
  void _toggleView() {
    setState(() => _isGrid = !_isGrid);
  }

  void _selectFilter(_NoteFilter filter) {
    setState(() => _filter = filter);
  }

  void _toggleChecklistItem(String label) {
    setState(() {
      if (_checkedItems.contains(label)) {
        _checkedItems.remove(label);
      } else {
        _checkedItems.add(label);
      }
    });
  }

  bool _matchesFilter(_Note note) {
    return switch (_filter) {
      _NoteFilter.all => true,
      _NoteFilter.pinned => note.pinned,
      _NoteFilter.checklists => note.checklist,
      _NoteFilter.reminders => note.reminder,
    };
  }

  @override
  Widget build(BuildContext context) {
    final pinnedNotes = _notes.where((note) {
      return note.pinned && _matchesFilter(note);
    }).toList();
    final otherNotes = _notes.where((note) {
      return !note.pinned && _matchesFilter(note);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _NotesAppBar(
        onMenu: () => _openNotesHome(context),
        onMultiSelect: () => _openMultiSelect(context),
<<<<<<< HEAD
        onSearch: () => _openSearch(context),
        onProfile: () => _openEditProfile(context),
=======
        onSearch: () => _showComingSoon('Search'),
        onProfile: () => _showComingSoon('Profile'),
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 76),
        child: SizedBox(
          width: 56,
          height: 56,
          child: FloatingActionButton(
            key: const Key('new_note_fab'),
<<<<<<< HEAD
            onPressed: () => _openTextEditor(context),
=======
            onPressed: () => _showComingSoon('Editor'),
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
            backgroundColor: AppColors.secondaryContainer,
            foregroundColor: AppColors.onSecondaryContainer,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.edit, size: 28),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
<<<<<<< HEAD
      bottomNavigationBar: _BottomNav(onSelect: _handleBottomNav),
      body: LayoutBuilder(
        builder: (context, constraints) {
=======
      bottomNavigationBar: _BottomNav(onSelect: _showComingSoon),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = _isGrid
              ? (constraints.maxWidth - 12) / 2
              : constraints.maxWidth;

>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
          return SingleChildScrollView(
            key: const Key('notes_body_scroll'),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 112),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Greeting(isGrid: _isGrid, onToggle: _toggleView),
                const SizedBox(height: 16),
                _FilterRow(
                  selected: _filter,
                  onSelect: _selectFilter,
                  onColorTap: _showComingSoon,
                ),
                const SizedBox(height: 20),
                _NoteSection(
                  title: 'Pinned',
                  showPinIcon: true,
                  notes: pinnedNotes,
<<<<<<< HEAD
                  isGrid: _isGrid,
                  checkedItems: _checkedItems,
                  onToggleChecklist: _toggleChecklistItem,
                  onOpenNote: (note) => _openNote(context, note),
=======
                  cardWidth: cardWidth,
                  checkedItems: _checkedItems,
                  onToggleChecklist: _toggleChecklistItem,
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
                ),
                const SizedBox(height: 20),
                _NoteSection(
                  title: 'Others',
                  notes: otherNotes,
<<<<<<< HEAD
                  isGrid: _isGrid,
                  checkedItems: _checkedItems,
                  onToggleChecklist: _toggleChecklistItem,
                  onOpenNote: (note) => _openNote(context, note),
=======
                  cardWidth: cardWidth,
                  checkedItems: _checkedItems,
                  onToggleChecklist: _toggleChecklistItem,
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NotesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _NotesAppBar({
    required this.onMenu,
    required this.onMultiSelect,
    required this.onSearch,
    required this.onProfile,
  });

  final VoidCallback onMenu;
  final VoidCallback onMultiSelect;
  final VoidCallback onSearch;
  final VoidCallback onProfile;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.92),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A1A2E2B),
            blurRadius: 8,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              IconButton(
                key: const Key('dashboard_menu_button'),
                icon: const Icon(Icons.menu, color: AppColors.onSurface),
                tooltip: 'Open drawer',
                onPressed: onMenu,
              ),
              const SizedBox(width: 4),
<<<<<<< HEAD
              // Add logo image
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Image.asset(
                  'assets/notepad_logo.webp',
                  width: 28,
                  height: 28,
                  color: AppColors.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 4),
=======
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.edit_note,
                  size: 18,
                  color: AppColors.onPrimary,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'NoteNest',
                style: TextStyle(
                  fontSize: 20,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                  color: AppColors.onSurface,
                ),
              ),
              const Spacer(),
              IconButton(
                key: const Key('dashboard_multi_select_button'),
                icon: const Icon(
                  Icons.select_all,
                  color: AppColors.onSurfaceVariant,
                ),
                tooltip: 'Multi select',
                onPressed: onMultiSelect,
              ),
              IconButton(
                icon: const Icon(
                  Icons.search,
<<<<<<< HEAD
=======
                  size: 24,
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
                  color: AppColors.onSurfaceVariant,
                ),
                tooltip: 'Search notes',
                onPressed: onSearch,
              ),
<<<<<<< HEAD
              IconButton(
                icon: const Icon(
                  Icons.person,
                  color: AppColors.onSurfaceVariant,
                ),
                tooltip: 'Profile',
                onPressed: onProfile,
=======
              const SizedBox(width: 4),
              Tooltip(
                message: 'Profile',
                child: GestureDetector(
                  onTap: onProfile,
                  child: Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primaryFixedDim,
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x140A1F1C),
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 18,
                      color: AppColors.onPrimaryFixed,
                    ),
                  ),
                ),
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.isGrid, required this.onToggle});

  final bool isGrid;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'My Notes',
                style: TextStyle(
                  fontSize: 22,
                  height: 1.27,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                  color: AppColors.onSurface,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '6 notes · 2 pinned',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.43,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Material(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            key: const Key('view_toggle'),
            onTap: onToggle,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isGrid ? Icons.grid_view : Icons.view_agenda,
                    size: 20,
                    color: AppColors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isGrid ? 'Grid' : 'List',
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.33,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.selected,
    required this.onSelect,
    required this.onColorTap,
  });

  final _NoteFilter selected;
  final ValueChanged<_NoteFilter> onSelect;
  final ValueChanged<String> onColorTap;

  static const _colorDots = <(Color, String)>[
    (AppColors.secondaryFixed, 'warm amber'),
    (AppColors.errorContainer, 'soft rose'),
    (AppColors.primaryFixed, 'mint teal'),
    (AppColors.tertiaryFixed, 'sage'),
    (AppColors.surfaceContainerLowest, 'paper white'),
    (AppColors.secondaryFixedDim, 'goldenrod'),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      key: const Key('filter_scroll'),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final filter in _NoteFilter.values)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _FilterChip(
                filter: filter,
                selected: filter == selected,
                onSelect: onSelect,
              ),
            ),
          const SizedBox(width: 4),
          for (final dot in _colorDots)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Tooltip(
                message: 'Filter by ${dot.$2}',
                child: GestureDetector(
                  onTap: () => onColorTap('${dot.$2} color filter'),
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: dot.$1,
                      shape: BoxShape.circle,
                      border: dot.$1 == AppColors.surfaceContainerLowest
                          ? Border.all(color: AppColors.outlineVariant)
                          : null,
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0D1A2E2B),
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.filter,
    required this.selected,
    required this.onSelect,
  });

  final _NoteFilter filter;
  final bool selected;
  final ValueChanged<_NoteFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.primaryContainer
          : AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(16),
      elevation: selected ? 1 : 0,
      child: InkWell(
        key: Key('filter_${filter.name}'),
        onTap: () => onSelect(filter),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          child: Text(
            filter.label,
            style: TextStyle(
              fontSize: 12,
              height: 1.33,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
              color: selected
                  ? AppColors.onPrimary
                  : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _NoteSection extends StatelessWidget {
  const _NoteSection({
    required this.title,
    required this.notes,
<<<<<<< HEAD
    required this.isGrid,
    required this.checkedItems,
    required this.onToggleChecklist,
    required this.onOpenNote,
=======
    required this.cardWidth,
    required this.checkedItems,
    required this.onToggleChecklist,
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
    this.showPinIcon = false,
  });

  final String title;
  final List<_Note> notes;
<<<<<<< HEAD
  final bool isGrid;
  final Set<String> checkedItems;
  final ValueChanged<String> onToggleChecklist;
  final ValueChanged<_Note> onOpenNote;
=======
  final double cardWidth;
  final Set<String> checkedItems;
  final ValueChanged<String> onToggleChecklist;
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
  final bool showPinIcon;

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isGrid ? 2 : 1,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return _NoteCard(
          note: note,
          checkedItems: checkedItems,
          onToggleChecklist: onToggleChecklist,
          onTap: () => onOpenNote(note),
        );
      },
=======
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (showPinIcon) ...[
              const Icon(
                Icons.push_pin,
                size: 16,
                color: AppColors.primaryContainer,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                height: 1.43,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.1,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final note in notes)
              SizedBox(
                width: cardWidth,
                child: _NoteCard(
                  note: note,
                  checkedItems: checkedItems,
                  onToggleChecklist: onToggleChecklist,
                ),
              ),
          ],
        ),
      ],
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
    );
  }
}

class _NoteCard extends StatelessWidget {
  const _NoteCard({
    required this.note,
    required this.checkedItems,
    required this.onToggleChecklist,
<<<<<<< HEAD
    required this.onTap,
=======
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
  });

  final _Note note;
  final Set<String> checkedItems;
  final ValueChanged<String> onToggleChecklist;
<<<<<<< HEAD
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: Key('note_card_${note.title}'),
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    note.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.3,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.1,
                      color: note.titleColor,
                    ),
                  ),
                ),
                for (final icon in note.trailingIcons) ...[
                  const SizedBox(width: 8),
                  Icon(icon, size: 16, color: note.iconColor ?? note.bodyColor),
                ],
              ],
            ),
            const SizedBox(height: 12),
            if (note.checklist)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final item in note.checklistItems)
                    _ChecklistRow(
                      label: item,
                      checked: checkedItems.contains(item),
                      onTap: () => onToggleChecklist(item),
                    ),
                ],
              )
            else
              Text(
                note.body ?? '',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.43,
                  color: note.bodyColor,
                ),
              ),
            const SizedBox(height: 12),
            Text(
              note.time,
              style: TextStyle(
                fontSize: 12,
                height: 1.33,
                color: note.timeColor ?? note.bodyColor,
              ),
            ),
          ],
        ),
=======

  @override
  Widget build(BuildContext context) {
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
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  note.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.3,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.1,
                    color: note.titleColor,
                  ),
                ),
              ),
              for (final icon in note.trailingIcons) ...[
                const SizedBox(width: 8),
                Icon(icon, size: 16, color: note.iconColor ?? note.bodyColor),
              ],
            ],
          ),
          const SizedBox(height: 12),
          if (note.checklist)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final item in note.checklistItems)
                  _ChecklistRow(
                    label: item,
                    checked: checkedItems.contains(item),
                    onTap: () => onToggleChecklist(item),
                  ),
              ],
            )
          else
            Text(
              note.body ?? '',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                height: 1.43,
                color: note.bodyColor,
              ),
            ),
          const SizedBox(height: 12),
          Text(
            note.time,
            style: TextStyle(
              fontSize: 12,
              height: 1.33,
              color: note.timeColor ?? note.bodyColor,
            ),
          ),
        ],
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
      ),
    );
  }
}

class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({
    required this.label,
    required this.checked,
    required this.onTap,
  });

  final String label;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: Key('checklist_$label'),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: checked
                    ? AppColors.primaryContainer
                    : AppColors.surfaceContainerLowest.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(6),
              ),
              child: checked
                  ? const Icon(
                      Icons.check,
                      size: 14,
                      color: AppColors.onPrimary,
                    )
                  : null,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.43,
                  color: checked
                      ? AppColors.onPrimaryFixedVariant.withValues(alpha: 0.7)
                      : AppColors.onPrimaryFixed,
                  decoration: checked
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.onSelect});

  final ValueChanged<String> onSelect;

  static const _items = <(String, IconData)>[
    ('Notes', Icons.description),
    ('Reminders', Icons.notifications),
    ('Folders', Icons.folder),
    ('Settings', Icons.settings),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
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
                child: _NavItem(
                  label: item.$1,
                  icon: item.$2,
                  active: item.$1 == 'Notes',
                  onTap: () => onSelect(item.$1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active
        ? AppColors.primaryContainer
        : AppColors.onSurfaceVariant;

    return InkWell(
      key: Key('nav_$label'),
      onTap: active ? () {} : onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 64,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: active
                  ? AppColors.surfaceContainerHigh
                  : AppColors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 24, color: color),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              height: 1.33,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              letterSpacing: 0,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
