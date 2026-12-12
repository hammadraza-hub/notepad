import 'package:material_ui/material_ui.dart';

import '../screens/edit_profile_screen.dart';
import '../screens/search_empty_screen.dart';
import '../screens/search_results_screen.dart';
import '../theme/app_colors.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  int _selectedFilter = 0;
  int _selectedColor = -1;
  final List<String> _recentSearches = [
    'Farmers market',
    'Sourdough recipe',
    'Q3 OKRs',
  ];

  static const _filters = <(String, IconData)>[
    ('All', Icons.check),
    ('Text', Icons.notes),
    ('Checklist', Icons.check_box),
    ('With reminder', Icons.notifications),
  ];

  static const _colors = <(Color, Color)>[
    (AppColors.secondaryFixed, AppColors.onSecondaryFixed),
    (AppColors.errorContainer, AppColors.onErrorContainer),
    (AppColors.primaryFixed, AppColors.onPrimaryFixed),
    (AppColors.tertiaryFixed, AppColors.onTertiaryFixed),
    (AppColors.secondaryFixedDim, AppColors.onSecondaryFixed),
    (AppColors.surfaceContainerHighest, AppColors.onSurface),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _comingSoon(String label) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$label will be added soon')));
  }

  static const _resultKeywords = <String>[
    'market',
    'sourdough',
    'grocery',
    'groceries',
    'produce',
    'farmers',
    'recipe',
    'campaign',
    'errand',
    'q2',
    'local',
    'work',
  ];

  bool _hasResults(String query) {
    final lower = query.toLowerCase();
    return _resultKeywords.any(lower.contains);
  }

  void _openResults(String query) {
    final trimmed = query.trim();
    final Widget destination = trimmed.isNotEmpty && !_hasResults(trimmed)
        ? SearchEmptyScreen(query: trimmed)
        : SearchResultsScreen(query: trimmed.isEmpty ? 'market' : trimmed);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => destination),
    );
  }

  void _clearAllRecents() {
    setState(_recentSearches.clear);
  }

  void _removeRecent(String value) {
    setState(() => _recentSearches.remove(value));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _SearchHeader(
        controller: _searchController,
        onBack: () => Navigator.of(context).maybePop(),
        onSubmitted: _openResults,
        onAvatar: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const EditProfileScreen()),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildFilters(),
              const SizedBox(height: 24),
              _buildRecentSearches(),
              const SizedBox(height: 24),
              _buildJumpBackIn(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < _filters.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _FilterChip(
                label: _filters[i].$1,
                icon: _filters[i].$2,
                selected: _selectedFilter == i,
                onTap: () => setState(() => _selectedFilter = i),
              ),
            ),
          Container(
            width: 1,
            height: 20,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            color: AppColors.outlineVariant.withValues(alpha: 0.4),
          ),
          for (var i = 0; i < _colors.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _ColorDot(
                color: _colors[i].$1,
                checkColor: _colors[i].$2,
                selected: _selectedColor == i,
                onTap: () => setState(
                  () => _selectedColor = _selectedColor == i ? -1 : i,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRecentSearches() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              const Text(
                'Recent searches',
                style: TextStyle(
                  fontSize: 16,
                  height: 1.375,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
              const Spacer(),
              if (_recentSearches.isNotEmpty)
                TextButton(
                  onPressed: _clearAllRecents,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                  ),
                  child: const Text(
                    'Clear all',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.24,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (_recentSearches.isEmpty)
          const _EmptyRecents()
        else
          for (final value in _recentSearches)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _RecentItem(
                value: value,
                onTap: () {
                  _searchController.text = value;
                  _searchController.selection = TextSelection.collapsed(
                    offset: value.length,
                  );
                  setState(() {});
                },
                onRemove: () => _removeRecent(value),
              ),
            ),
      ],
    );
  }

  Widget _buildJumpBackIn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'Jump back in',
            style: TextStyle(
              fontSize: 16,
              height: 1.375,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _JumpCard(
                background: AppColors.secondaryFixed,
                icon: Icons.push_pin,
                iconColor: AppColors.onSecondaryFixed,
                title: 'Pinned notes',
                subtitle: '4 items',
                titleColor: AppColors.onSecondaryFixed,
                subtitleColor: AppColors.onSecondaryFixedVariant,
                onTap: () => _comingSoon('Pinned notes'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _JumpCard(
                background: AppColors.tertiaryFixed,
                icon: Icons.label,
                iconColor: AppColors.onTertiaryFixed,
                title: 'Browse tags',
                subtitle: '12 labels',
                titleColor: AppColors.onTertiaryFixed,
                subtitleColor: AppColors.onTertiaryFixedVariant,
                onTap: () => _comingSoon('Browse tags'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SearchHeader extends StatelessWidget implements PreferredSizeWidget {
  const _SearchHeader({
    required this.controller,
    required this.onBack,
    required this.onSubmitted,
    required this.onAvatar,
  });

  final TextEditingController controller;
  final VoidCallback onBack;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onAvatar;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface.withValues(alpha: 0.85),
      padding: EdgeInsets.only(top: MediaQuery.viewPaddingOf(context).top),
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              IconButton(
                onPressed: onBack,
                tooltip: 'Back',
                icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.only(left: 16, right: 2),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          autofocus: true,
                          textInputAction: TextInputAction.search,
                          onSubmitted: onSubmitted,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.57,
                            color: AppColors.onSurface,
                          ),
                          decoration: const InputDecoration(
                            isCollapsed: true,
                            border: InputBorder.none,
                            hintText: 'Notenest Search',
                            hintStyle: TextStyle(
                              fontSize: 14,
                              height: 1.57,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 40,
                        height: 40,
                        child: IconButton(
                          onPressed: () {
                            controller.clear();
                          },
                          tooltip: 'Clear search',
                          padding: EdgeInsets.zero,
                          icon: const Icon(
                            Icons.close,
                            size: 20,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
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

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.onPrimary : AppColors.onSurfaceVariant;
    return Material(
      color: selected
          ? AppColors.primaryContainer
          : AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(999),
      elevation: selected ? 1 : 0,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 32,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.24,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({
    required this.color,
    required this.checkColor,
    required this.selected,
    required this.onTap,
  });

  final Color color;
  final Color checkColor;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: selected ? 1.1 : 1,
        duration: const Duration(milliseconds: 150),
        child: Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                color: Color(0x140A1F1C),
                blurRadius: 4,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: selected
              ? Icon(Icons.check, size: 14, color: checkColor)
              : null,
        ),
      ),
    );
  }
}

class _RecentItem extends StatelessWidget {
  const _RecentItem({
    required this.value,
    required this.onTap,
    required this.onRemove,
  });

  final String value;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.all(Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onTap,
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                child: Row(
                  children: [
                    const Icon(
                      Icons.history,
                      size: 20,
                      color: AppColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.57,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            width: 40,
            height: 40,
            child: IconButton(
              onPressed: onRemove,
              tooltip: 'Remove $value',
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.close,
                size: 18,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}

class _EmptyRecents extends StatelessWidget {
  const _EmptyRecents();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.primaryFixed,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.manage_search,
              size: 24,
              color: AppColors.onPrimaryFixed,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Fresh slate',
            style: TextStyle(
              fontSize: 16,
              height: 1.375,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Your recent searches will appear here as you explore your notes.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _JumpCard extends StatelessWidget {
  const _JumpCard({
    required this.background,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.titleColor,
    required this.subtitleColor,
    required this.onTap,
  });

  final Color background;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Color titleColor;
  final Color subtitleColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest.withValues(
                    alpha: 0.7,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 20, color: iconColor),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.14,
                  color: titleColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: subtitleColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
