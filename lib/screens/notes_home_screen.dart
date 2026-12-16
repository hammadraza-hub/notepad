import 'dart:ui' as ui;

import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../features/authentication/providers/auth_provider.dart';

import '../screens/archive_screen.dart';
import '../screens/calendar_screen.dart';
import '../screens/search_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/trash_screen.dart';
import '../theme/app_colors.dart';

// ============================================================
// NOTES HOME SCREEN
// ============================================================

class NotesHomeScreen extends StatefulWidget {
  const NotesHomeScreen({super.key});

  @override
  State<NotesHomeScreen> createState() => _NotesHomeScreenState();
}

class _NotesHomeScreenState extends State<NotesHomeScreen> {
  bool _drawerOpen = true;

  void _showComingSoon(String label) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$label will be added soon')));
  }

  void _openSearch() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (context) => const SearchScreen()));
  }

  void _handleBottomNav(String label) {
    if (label == 'Archive') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (context) => const ArchiveScreen()),
      );
      return;
    }

    if (label == 'Calendar') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (context) => const CalendarScreen()),
      );
      return;
    }

    _showComingSoon(label);
  }

  void _openDrawer() {
    setState(() => _drawerOpen = true);
  }

  void _closeDrawer() {
    setState(() => _drawerOpen = false);
  }

  void _selectDrawerItem(String label) {
    _closeDrawer();

    switch (label) {
      case 'Settings':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const SettingsScreen()),
        );
        break;

      case 'Calendar':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const CalendarScreen()),
        );
        break;

      case 'Archive':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const ArchiveScreen()),
        );
        break;

      case 'Trash':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const TrashScreen()),
        );
        break;

      default:
        _showComingSoon(label);
    }
  }

  @override
  Widget build(BuildContext context) {
    final drawerWidth = (MediaQuery.sizeOf(context).width * 0.84)
        .clamp(0.0, 340.0)
        .toDouble();

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                ignoring: _drawerOpen,
                child: _BackgroundLayer(onSearch: _openSearch),
              ),
            ),

            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _NotesHomeHeader(
                onMenu: _openDrawer,
                onSearch: _openSearch,
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _HomeBottomNav(onSelect: _handleBottomNav),
            ),

            const Positioned(
              right: 20,
              bottom: 96,
              child: IgnorePointer(child: _BackgroundFab()),
            ),

            if (_drawerOpen)
              Positioned.fill(
                child: GestureDetector(
                  key: const Key('drawer_scrim'),
                  onTap: _closeDrawer,
                  child: Container(
                    color: const Color(0x800A1F1C),
                    child: BackdropFilter(
                      filter: ui.ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              ),

            AnimatedPositioned(
              key: const Key('nav_drawer'),
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              top: 0,
              bottom: 0,
              left: _drawerOpen ? 0 : -drawerWidth,
              width: drawerWidth,
              child: _NavigationDrawer(
                onClose: _closeDrawer,
                onSelect: _selectDrawerItem,
                onUpgrade: () => _showComingSoon('Upgrade'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// NOTE DATA MODEL
// ============================================================

class _NoteData {
  const _NoteData({
    required this.title,
    required this.time,
    required this.color,
    this.body,
    this.checklist = const [],
    this.showPin = false,
  });

  final String title;
  final String? body;
  final String time;
  final Color color;
  final List<(bool, String)> checklist;
  final bool showPin;
}

// ============================================================
// BACKGROUND NOTES
// ============================================================

class _BackgroundLayer extends StatelessWidget {
  const _BackgroundLayer({required this.onSearch});

  final VoidCallback onSearch;

  static const List<_NoteData> _notes = [
    _NoteData(
      title: 'Weekend Market',
      body: 'Fresh sourdough, pasture eggs, heirloom tomatoes, lavender bundle for bedside table.',
      time: 'Today, 9:20 AM',
      color: Color(0x99FFF59D),
      showPin: true,
    ),
    _NoteData(
      title: 'Morning Ritual',
      time: 'Yesterday',
      color: Color(0x99C8E6C9),
      checklist: [
        (true, '10m Breathwork'),
        (false, 'Cold matcha brew'),
        (false, 'Write 3 gratitude notes'),
      ],
    ),
    _NoteData(
      title: 'Book Quotes',
      body: '"Attention is the rarest and purest form of generosity."',
      time: 'Oct 12',
      color: Color(0x99F8BBD0),
    ),
    _NoteData(
      title: 'Podcast Sparks',
      body: 'Spatial interfaces, haptic pacing, and quiet software dynamics.',
      time: 'Oct 09',
      color: Color(0x99E1BEE7),
    ),
    _NoteData(
      title: 'Project Ideas',
      body: 'Build a beautiful Flutter application with smooth animations and a clean interface.',
      time: 'Today',
      color: Color(0x99BBDEFB),
    ),
    _NoteData(
      title: 'Daily Goals',
      time: 'Today',
      color: Color(0x99FFE0B2),
      checklist: [
        (true, 'Complete morning routine'),
        (false, 'Read 20 pages'),
        (false, 'Practice Flutter development'),
        (false, 'Review project progress'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.35,
      child: ImageFiltered(
        imageFilter: ui.ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth < 360 ? 1 : 2;

            return CustomScrollView(
              key: const Key('notes_home_background'),
              physics: const BouncingScrollPhysics(),
              slivers: [
                // SEARCH BAR AND CATEGORY CHIPS
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 80, 16, 16),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _BackgroundSearchBar(onTap: onSearch),
                      const SizedBox(height: 16),
                      const _BackgroundChips(),
                      const SizedBox(height: 16),
                    ]),
                  ),
                ),

                // MASONRY NOTES GRID
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  sliver: SliverMasonryGrid.count(
                    crossAxisCount: columns,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childCount: _notes.length,
                    itemBuilder: (context, index) {
                      final note = _notes[index];

                      return _BackgroundNoteCard(
                        key: ValueKey('${note.title}_$index'),
                        title: note.title,
                        body: note.body,
                        time: note.time,
                        color: note.color,
                        checklist: note.checklist,
                        showPin: note.showPin,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
// ============================================================
// SEARCH BAR
// ============================================================

class _BackgroundSearchBar extends StatelessWidget {
  const _BackgroundSearchBar({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D1A2E2B),
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(
              Icons.search,
              size: 20,
              color: AppColors.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'Search your nest...',
                style: TextStyle(fontSize: 14, color: AppColors.outline),
              ),
            ),
            const Icon(
              Icons.grid_view,
              size: 20,
              color: AppColors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// CATEGORY CHIPS
// ============================================================

class _BackgroundChips extends StatelessWidget {
  const _BackgroundChips();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _chip('All Notes', selected: true),
          const SizedBox(width: 8),
          _chip('Personal'),
          const SizedBox(width: 8),
          _chip('Work'),
          const SizedBox(width: 8),
          _chip('Recipes'),
        ],
      ),
    );
  }

  Widget _chip(String label, {bool selected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primaryContainer
            : AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: selected ? AppColors.onPrimary : AppColors.onSurfaceVariant,
        ),
      ),
    );
  }
}

// ============================================================
// RESPONSIVE NOTE CARD
// ============================================================

class _BackgroundNoteCard extends StatelessWidget {
  const _BackgroundNoteCard({
    super.key,
    required this.title,
    required this.time,
    required this.color,
    this.body,
    this.checklist = const [],
    this.showPin = false,
  });

  final String title;
  final String? body;
  final String time;
  final Color color;
  final List<(bool, String)> checklist;
  final bool showPin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      // No fixed height: card grows according to its content.
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: color,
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TITLE
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  softWrap: true,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
              ),

              if (showPin) ...[
                const SizedBox(width: 6),
                const Icon(Icons.push_pin, size: 18, color: AppColors.primary),
              ],
            ],
          ),

          // BODY
          if (body != null && body!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              body!,
              softWrap: true,
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],

          // CHECKLIST
          if (checklist.isNotEmpty) ...[
            const SizedBox(height: 8),

            ...checklist.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 3),
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: item.$1
                            ? AppColors.primaryContainer.withValues(alpha: 0.4)
                            : AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: AppColors.outline.withValues(alpha: 0.3),
                        ),
                      ),
                      child: item.$1
                          ? const Icon(
                              Icons.check,
                              size: 12,
                              color: AppColors.primary,
                            )
                          : null,
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        item.$2,
                        softWrap: true,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.35,
                          color: AppColors.onSurfaceVariant,
                          decoration: item.$1
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],

          // DATE / TIME
          const SizedBox(height: 12),

          Text(
            time,
            softWrap: true,
            style: const TextStyle(fontSize: 12, color: AppColors.outline),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// BACKGROUND FAB
// ============================================================

class _BackgroundFab extends StatelessWidget {
  const _BackgroundFab();

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.4,
      child: Container(
        width: 56,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.secondaryContainer,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x405E4300),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: const Icon(
          Icons.edit,
          size: 28,
          color: AppColors.onSecondaryFixed,
        ),
      ),
    );
  }
}

// ============================================================
// HOME HEADER
// ============================================================

class _NotesHomeHeader extends StatelessWidget {
  const _NotesHomeHeader({required this.onMenu, required this.onSearch});

  final VoidCallback onMenu;
  final VoidCallback onSearch;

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
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            IconButton(
              key: const Key('home_menu_button'),
              icon: const Icon(Icons.menu, color: AppColors.onSurface),
              tooltip: 'Open drawer',
              onPressed: onMenu,
            ),

            const SizedBox(width: 4),

            const Text(
              'Notes Home',
              style: TextStyle(
                fontSize: 20,
                height: 1.27,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
                color: AppColors.onSurface,
              ),
            ),

            const Spacer(),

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
                boxShadow: [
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
                color: AppColors.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// BOTTOM NAVIGATION
// ============================================================

class _HomeBottomNav extends StatelessWidget {
  const _HomeBottomNav({required this.onSelect});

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
              child: _HomeNavItem(
                label: item.$1,
                icon: item.$2,
                active: item.$1 == 'Notes',
                onTap: () => onSelect(item.$1),
              ),
            ),
        ],
      ),
    );
  }
}

class _HomeNavItem extends StatelessWidget {
  const _HomeNavItem({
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
      key: Key('home_nav_$label'),
      onTap: active ? () {} : onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: color),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              height: 1.33,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// NAVIGATION DRAWER
// ============================================================

class _NavigationDrawer extends StatelessWidget {
  const _NavigationDrawer({
    required this.onClose,
    required this.onSelect,
    required this.onUpgrade,
  });

  final VoidCallback onClose;
  final ValueChanged<String> onSelect;
  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLowest,
      elevation: 16,
      shadowColor: const Color(0x470A1F1C),
      borderRadius: const BorderRadius.horizontal(right: Radius.circular(28)),
      child: ClipRRect(
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(28)),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _DrawerTop(onClose: onClose),
              const SizedBox(height: 4),
              _DrawerNav(onSelect: onSelect),
              const SizedBox(height: 16),
              _PremiumCard(onUpgrade: onUpgrade),
              const _DrawerFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// DRAWER TOP
// ============================================================

class _DrawerTop extends StatelessWidget {
  const _DrawerTop({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 16, 8),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.eco, size: 18, color: AppColors.primary),
              const SizedBox(width: 4),
              const Text(
                'NoteNest',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                  color: AppColors.primary,
                ),
              ),
              const Spacer(),
              const Text(
                'Synced',
                style: TextStyle(fontSize: 12, color: AppColors.outline),
              ),
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.primaryContainer,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              AppColors.primaryFixedDim,
                              AppColors.secondaryFixed,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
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
                          size: 24,
                          color: AppColors.onPrimaryFixed,
                        ),
                      ),

                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 14,
                          height: 14,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            size: 10,
                            color: AppColors.onPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                context.watch<AuthProvider>().displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 20,
                                  height: 1.3,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.2,
                                  color: AppColors.onSurface,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.check_circle,
                              size: 16,
                              color: AppColors.secondary,
                            ),
                          ],
                        ),

                        const SizedBox(height: 2),

                        Text(
                          context.watch<AuthProvider>().user?.email ??
                              'Guest account',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    icon: const Icon(
                      Icons.expand_more,
                      color: AppColors.onSurfaceVariant,
                    ),
                    tooltip: 'Switch account',
                    onPressed: onClose,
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

// ============================================================
// DRAWER NAVIGATION ITEMS
// ============================================================

class _DrawerNav extends StatelessWidget {
  const _DrawerNav({required this.onSelect});

  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          _DrawerItem(
            key: const Key('drawer_item_All Notes'),
            icon: Icons.notes,
            label: 'All Notes',
            badge: '24',
            active: true,
            badgeFilled: true,
            onTap: () => onSelect('All Notes'),
          ),

          _DrawerItem(
            key: const Key('drawer_item_Calendar'),
            icon: Icons.calendar_month,
            label: 'Calendar',
            badge: '5',
            onTap: () => onSelect('Calendar'),
          ),

          _DrawerItem(
            key: const Key('drawer_item_Reminders'),
            icon: Icons.alarm,
            label: 'Reminders',
            badge: '3',
            onTap: () => onSelect('Reminders'),
          ),

          const _DrawerDivider(),

          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'ORGANIZE',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: AppColors.outline,
                ),
              ),
            ),
          ),

          _DrawerItem(
            key: const Key('drawer_item_Archive'),
            icon: Icons.archive,
            label: 'Archive',
            badge: '12',
            onTap: () => onSelect('Archive'),
          ),

          _DrawerItem(
            key: const Key('drawer_item_Trash'),
            icon: Icons.delete,
            label: 'Trash',
            onTap: () => onSelect('Trash'),
          ),

          const _DrawerDivider(),

          _DrawerItem(
            key: const Key('drawer_item_Settings'),
            icon: Icons.settings,
            label: 'Settings',
            onTap: () => onSelect('Settings'),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// DRAWER DIVIDER
// ============================================================

class _DrawerDivider extends StatelessWidget {
  const _DrawerDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: AppColors.surfaceContainerHigh,
    );
  }
}

// ============================================================
// DRAWER ITEM
// ============================================================

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge,
    this.active = false,
    this.badgeFilled = false,
  });

  final IconData icon;
  final String label;
  final String? badge;
  final bool active;
  final bool badgeFilled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.primary : AppColors.onSurfaceVariant;

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        color: active ? AppColors.surfaceContainerHigh : null,
        borderRadius: BorderRadius.circular(24),
        boxShadow: active
            ? const [
                BoxShadow(
                  color: Color(0x0D1A2E2B),
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(icon, size: 22, color: color),

              const SizedBox(width: 16),

              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                    letterSpacing: active ? -0.1 : 0,
                    color: color,
                  ),
                ),
              ),

              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: badgeFilled
                        ? AppColors.primaryContainer
                        : AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    badge!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: badgeFilled
                          ? AppColors.onPrimary
                          : AppColors.onSurfaceVariant,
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

// ============================================================
// PREMIUM CARD
// ============================================================

class _PremiumCard extends StatelessWidget {
  const _PremiumCard({required this.onUpgrade});

  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppColors.secondaryFixed,
                  AppColors.secondaryContainer,
                  AppColors.secondaryFixedDim,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x595EB300),
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.onSecondaryFixed,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.workspace_premium,
                        size: 16,
                        color: AppColors.secondaryFixed,
                      ),
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      'NoteNest Pro',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                        color: AppColors.onSecondaryFixed,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                const Text(
                  'Unlimited sync, rich audio transcripts, and handcrafted pastel themes.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.43,
                    color: AppColors.onSecondaryFixedVariant,
                  ),
                ),

                const SizedBox(height: 12),

                Material(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    key: const Key('upgrade_button'),
                    onTap: onUpgrade,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      alignment: Alignment.center,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Upgrade Now',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onPrimary,
                            ),
                          ),

                          SizedBox(width: 6),

                          Icon(
                            Icons.arrow_forward,
                            size: 16,
                            color: AppColors.onPrimary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: 12,
            right: 12,
            child: IgnorePointer(
              child: Icon(
                Icons.auto_awesome,
                size: 26,
                color: AppColors.onSecondaryFixed.withValues(alpha: 0.4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// DRAWER FOOTER
// ============================================================

class _DrawerFooter extends StatelessWidget {
  const _DrawerFooter();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'NoteNest for Android',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, color: AppColors.outline),
            ),
          ),

          const SizedBox(width: 8),

          const Text(
            'v2.4.0 (52)',
            style: TextStyle(fontSize: 12, color: AppColors.outline),
          ),
        ],
      ),
    );
  }
}
