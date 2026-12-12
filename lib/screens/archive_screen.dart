import 'package:material_ui/material_ui.dart';

import '../screens/edit_profile_screen.dart';
import '../screens/search_screen.dart';
import '../theme/app_colors.dart';

class ArchiveScreen extends StatefulWidget {
  const ArchiveScreen({super.key});

  @override
  State<ArchiveScreen> createState() => _ArchiveScreenState();
}

class _ArchivedNote {
  const _ArchivedNote({
    required this.id,
    required this.title,
    required this.category,
    required this.categoryIcon,
    required this.archivedDate,
    required this.body,
    required this.background,
    required this.titleColor,
    required this.pillBackground,
    required this.pillForeground,
    required this.metaColor,
    required this.bodyColor,
    required this.buttonBackground,
    this.italic = false,
  });

  final String id;
  final String title;
  final String category;
  final IconData categoryIcon;
  final String archivedDate;
  final String body;
  final Color background;
  final Color titleColor;
  final Color pillBackground;
  final Color pillForeground;
  final Color metaColor;
  final Color bodyColor;
  final Color buttonBackground;
  final bool italic;
}

final List<_ArchivedNote> _initialNotes = <_ArchivedNote>[
  _ArchivedNote(
    id: 'note-1',
    title: 'Q3 Strategy Brainstorm & OKRs',
    category: 'Work',
    categoryIcon: Icons.business_center,
    archivedDate: 'Archived Aug 14',
    body:
        'Key priorities: refine core note-taking latency, ship calendar integrations, and finalize cross-device sync.',
    background: AppColors.secondaryFixed,
    titleColor: AppColors.onSecondaryFixed,
    pillBackground: AppColors.secondaryContainer,
    pillForeground: AppColors.onSecondaryContainer,
    metaColor: AppColors.onSecondaryFixedVariant,
    bodyColor: AppColors.onSecondaryFixedVariant,
    buttonBackground: AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
  ),
  _ArchivedNote(
    id: 'note-2',
    title: 'Winter Cabin Packing List',
    category: 'Travel',
    categoryIcon: Icons.flight,
    archivedDate: 'Archived Nov 28',
    body:
        'Thermal layers, snow boots, board games, French press, firewood bundle, and extra wool blankets.',
    background: AppColors.primaryFixed,
    titleColor: AppColors.onPrimaryFixed,
    pillBackground: AppColors.surfaceContainerLowest,
    pillForeground: AppColors.primary,
    metaColor: AppColors.onPrimaryFixedVariant,
    bodyColor: AppColors.onPrimaryFixedVariant,
    buttonBackground: AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
  ),
  _ArchivedNote(
    id: 'note-3',
    title: 'Balcony Herb Garden Setup',
    category: 'Home',
    categoryIcon: Icons.yard,
    archivedDate: 'Archived May 3',
    body:
        'Sweet basil, rosemary, mint, and cherry tomato planter boxes. Water every two mornings.',
    background: AppColors.surfaceContainer,
    titleColor: AppColors.onSurface,
    pillBackground: AppColors.tertiaryFixed,
    pillForeground: AppColors.onTertiaryFixed,
    metaColor: AppColors.onSurfaceVariant,
    bodyColor: AppColors.onSurfaceVariant,
    buttonBackground: AppColors.surfaceContainerLowest,
  ),
  _ArchivedNote(
    id: 'note-4',
    title: 'Favorite Poetry & Quotes',
    category: 'Personal',
    categoryIcon: Icons.favorite,
    archivedDate: 'Archived Feb 19',
    body:
        '\u201cTell me, what is it you plan to do with your one wild and precious life?\u201d \u2014 Mary Oliver',
    background: AppColors.surfaceContainerHigh,
    titleColor: AppColors.onSurface,
    pillBackground: AppColors.surfaceContainerLowest,
    pillForeground: AppColors.onSurfaceVariant,
    metaColor: AppColors.onSurfaceVariant,
    bodyColor: AppColors.onSurfaceVariant,
    buttonBackground: AppColors.surfaceContainerLowest,
    italic: true,
  ),
  _ArchivedNote(
    id: 'note-5',
    title: 'Sourdough Bread Troubleshooting',
    category: 'Recipes',
    categoryIcon: Icons.bakery_dining,
    archivedDate: 'Archived Jan 10',
    body:
        'Hydration adjustments for winter baking. Extended bulk fermentation by 45 mins for open crumb.',
    background: AppColors.tertiaryFixed,
    titleColor: AppColors.onTertiaryFixed,
    pillBackground: AppColors.surfaceContainerLowest,
    pillForeground: AppColors.tertiary,
    metaColor: AppColors.onTertiaryFixedVariant,
    bodyColor: AppColors.onTertiaryFixedVariant,
    buttonBackground: AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
  ),
  _ArchivedNote(
    id: 'note-6',
    title: "Gift Ideas for Maya's Birthday",
    category: 'Ideas',
    categoryIcon: Icons.lightbulb,
    archivedDate: 'Archived Dec 02',
    body: 'Ceramic matcha bowl, hand-poured cedarwood candle, or linen apron.',
    background: AppColors.surfaceContainerHighest,
    titleColor: AppColors.onSurface,
    pillBackground: AppColors.secondaryFixed,
    pillForeground: AppColors.onSecondaryFixed,
    metaColor: AppColors.onSurfaceVariant,
    bodyColor: AppColors.onSurfaceVariant,
    buttonBackground: AppColors.surfaceContainerLowest,
  ),
];

class _ArchiveScreenState extends State<ArchiveScreen> {
  late final List<_ArchivedNote> _notes = List<_ArchivedNote>.of(_initialNotes);
  String _selectedCategory = 'All Categories';

  static const _categories = <String>[
    'All Categories',
    'Work',
    'Travel',
    'Personal',
    'Recipes',
  ];

  List<_ArchivedNote> get _visibleNotes {
    if (_selectedCategory == 'All Categories') return _notes;
    return _notes.where((note) => note.category == _selectedCategory).toList();
  }

  void _showToast(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.inverseSurface,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 4),
        content: Row(
          children: [
            const Icon(
              Icons.check_circle,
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
        action: SnackBarAction(
          label: 'Dismiss',
          textColor: AppColors.secondaryFixed,
          onPressed: () => messenger.hideCurrentSnackBar(),
        ),
      ),
    );
  }

  void _unarchive(_ArchivedNote note) {
    setState(() => _notes.remove(note));
    _showToast('Restored "${note.title}" to notes');
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleNotes;
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _ArchiveHeader(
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
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildInfoBanner(),
              const SizedBox(height: 20),
              _buildFilterChips(),
              const SizedBox(height: 8),
              if (visible.isEmpty)
                _notes.isEmpty
                    ? const _ArchiveEmptyState()
                    : const _CategoryEmptyState()
              else
                for (final note in visible)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _ArchiveCard(
                      note: note,
                      onUnarchive: () => _unarchive(note),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoBanner() {
    final count = _notes.length;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.inventory_2,
              size: 22,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '$count archived note${count == 1 ? '' : 's'}',
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.33,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryFixed,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'Safe & searchable',
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.27,
                          letterSpacing: 0.33,
                          fontWeight: FontWeight.w500,
                          color: AppColors.onPrimaryFixed,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Archived notes remain safe and searchable. Unarchive anytime to return them to your active notes list.',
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
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          for (final category in _categories)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _ArchiveFilterChip(
                label: category,
                selected: _selectedCategory == category,
                onTap: () => setState(() => _selectedCategory = category),
              ),
            ),
        ],
      ),
    );
  }
}

class _ArchiveHeader extends StatelessWidget implements PreferredSizeWidget {
  const _ArchiveHeader({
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
                  'Archive',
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

class _ArchiveFilterChip extends StatelessWidget {
  const _ArchiveFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground =
        selected ? AppColors.onPrimary : AppColors.onSurfaceVariant;
    return Material(
      color: selected ? AppColors.primary : AppColors.surfaceContainer,
      borderRadius: BorderRadius.circular(999),
      elevation: selected ? 1 : 0,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                Icon(Icons.done, size: 16, color: foreground),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.33,
                  letterSpacing: 0.24,
                  fontWeight: FontWeight.w500,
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

class _ArchiveCard extends StatelessWidget {
  const _ArchiveCard({required this.note, required this.onUnarchive});

  final _ArchivedNote note;
  final VoidCallback onUnarchive;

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: note.pillBackground,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            note.categoryIcon,
                            size: 12,
                            color: note.pillForeground,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            note.category,
                            style: TextStyle(
                              fontSize: 11,
                              height: 1.27,
                              letterSpacing: 0.33,
                              fontWeight: FontWeight.w500,
                              color: note.pillForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      note.archivedDate,
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.27,
                        letterSpacing: 0.33,
                        color: note.metaColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  note.title,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.375,
                    letterSpacing: -0.2,
                    fontWeight: FontWeight.w600,
                    color: note.titleColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  note.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.57,
                    color: note.bodyColor,
                    fontStyle: note.italic ? FontStyle.italic : null,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Material(
                color: note.buttonBackground,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onUnarchive,
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.unarchive,
                      size: 22,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Opacity(
                opacity: 0.8,
                child: Text(
                  'Restore',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.27,
                    letterSpacing: 0.33,
                    color: note.metaColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ArchiveEmptyState extends StatelessWidget {
  const _ArchiveEmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.secondaryFixed,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.all_inbox,
              size: 32,
              color: AppColors.onSecondaryFixed,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Archive is completely clear',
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
            child: const Text(
              'Your archived thoughts have all flown back to your active nests. Enjoy the headspace!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.57,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryEmptyState extends StatelessWidget {
  const _CategoryEmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: const [
          Icon(Icons.all_inbox, size: 36, color: AppColors.outline),
          SizedBox(height: 8),
          Text(
            'No archived notes in this category',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
