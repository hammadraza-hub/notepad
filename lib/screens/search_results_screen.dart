import 'package:material_ui/material_ui.dart';

import '../screens/edit_profile_screen.dart';
import '../screens/note_editor_reminder_screen.dart';
import '../theme/app_colors.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key, this.query = 'market'});

  final String query;

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late final TextEditingController _searchController;

  int _selectedFilter = 0;
  int _selectedColor = -1;

  static const _filters = <(String, IconData)>[
    ('All', Icons.check),
    ('Text', Icons.notes),
    ('Checklist', Icons.check_box),
    ('With reminder', Icons.notifications),
  ];

  static const _colors = <Color>[
    AppColors.secondaryFixed,
    AppColors.errorContainer,
    AppColors.primaryFixed,
    AppColors.tertiaryFixed,
    AppColors.tertiaryFixedDim,
    AppColors.secondaryFixedDim,
  ];

  static const _notes = <_ResultNote>[
    _ResultNote(
      background: AppColors.secondaryFixed,
      titleColor: AppColors.onSecondaryFixed,
      bodyColor: AppColors.onSecondaryFixedVariant,
      variantColor: AppColors.onSecondaryFixedVariant,
      trailingIcon: Icons.push_pin,
      trailingColor: AppColors.onSecondaryFixedVariant,
      titleSegments: [
        ('Weekend Farmers ', false),
        ('Market', true),
      ],
      bodySegments: [
        (
          'Bring reusable canvas totes. Meet Maya near the flower stall at the ',
          false,
        ),
        ('market', true),
        ('...', false),
      ],
      chips: [
        ('Errands', null),
        ('Sat 9:00 AM', Icons.alarm),
      ],
      time: '2h ago',
    ),
    _ResultNote(
      background: AppColors.primaryFixed,
      titleColor: AppColors.onPrimaryFixed,
      bodyColor: AppColors.onPrimaryFixedVariant,
      variantColor: AppColors.onPrimaryFixedVariant,
      trailingIcon: Icons.work,
      trailingColor: AppColors.onPrimaryFixedVariant,
      titleSegments: [
        ('Q2 ', false),
        ('Market', true),
        ('ing Campaign', false),
      ],
      bodySegments: [
        (
          'Outline influencer outreach, product hunt teaser video, and ',
          false,
        ),
        ('market', true),
        (' research...', false),
      ],
      chips: [
        ('Work', null),
        ('Q2', null),
      ],
      time: 'Yesterday',
    ),
    _ResultNote(
      background: AppColors.tertiaryFixed,
      titleColor: AppColors.onTertiaryFixed,
      bodyColor: AppColors.onTertiaryFixedVariant,
      variantColor: AppColors.onTertiaryFixedVariant,
      trailingIcon: Icons.checklist,
      trailingColor: AppColors.onTertiaryFixedVariant,
      titleSegments: [
        ('Local ', false),
        ('Market', true),
        (' Produce List', false),
      ],
      bodySegments: [
        (
          'Heirloom tomatoes, fresh basil, sourdough loaf, wildflower honey...',
          false,
        ),
      ],
      chips: [
        ('Groceries', null),
        ('4/8 done', null),
      ],
      time: 'May 12',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.query);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _ResultsHeader(
        controller: _searchController,
        onBack: () => Navigator.of(context).maybePop(),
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
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    '${_notes.length} results',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.24,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Sorted by relevance',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.33,
                      color: AppColors.outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < _notes.length; i++) ...[
                _ResultCard(
                  note: _notes[i],
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => const NoteEditorReminderScreen(),
                    ),
                  ),
                ),
                if (i != _notes.length - 1) const SizedBox(height: 16),
              ],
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
              child: _ResultsFilterChip(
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
            color: AppColors.surfaceVariant,
          ),
          for (var i = 0; i < _colors.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _ResultsColorDot(
                color: _colors[i],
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
}

class _ResultNote {
  const _ResultNote({
    required this.background,
    required this.titleColor,
    required this.bodyColor,
    required this.variantColor,
    required this.trailingIcon,
    required this.trailingColor,
    required this.titleSegments,
    required this.bodySegments,
    required this.chips,
    required this.time,
  });

  final Color background;
  final Color titleColor;
  final Color bodyColor;
  final Color variantColor;
  final IconData trailingIcon;
  final Color trailingColor;
  final List<(String, bool)> titleSegments;
  final List<(String, bool)> bodySegments;
  final List<(String, IconData?)> chips;
  final String time;
}

class _ResultsHeader extends StatelessWidget implements PreferredSizeWidget {
  const _ResultsHeader({
    required this.controller,
    required this.onBack,
    required this.onAvatar,
  });

  final TextEditingController controller;
  final VoidCallback onBack;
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
                          textInputAction: TextInputAction.search,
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
                          onPressed: controller.clear,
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

class _ResultsFilterChip extends StatelessWidget {
  const _ResultsFilterChip({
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
          : AppColors.surfaceContainerLow,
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

class _ResultsColorDot extends StatelessWidget {
  const _ResultsColorDot({
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final Color color;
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
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0x140A1F1C),
                blurRadius: selected ? 6 : 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.note, required this.onTap});

  final _ResultNote note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: note.background,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _HighlightedText(
                      segments: note.titleSegments,
                      color: note.titleColor,
                      baseStyle: const TextStyle(
                        fontSize: 16,
                        height: 1.375,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    note.trailingIcon,
                    size: 18,
                    color: note.trailingColor,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              _HighlightedText(
                segments: note.bodySegments,
                color: note.bodyColor,
                baseStyle: const TextStyle(fontSize: 14, height: 1.43),
                maxLines: 2,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        for (final chip in note.chips)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLowest
                                  .withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (chip.$2 != null) ...[
                                  Icon(
                                    chip.$2,
                                    size: 12,
                                    color: note.titleColor,
                                  ),
                                  const SizedBox(width: 4),
                                ],
                                Text(
                                  chip.$1,
                                  style: TextStyle(
                                    fontSize: 11,
                                    height: 1.27,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.33,
                                    color: note.titleColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    note.time,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.27,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.33,
                      color: note.variantColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightedText extends StatelessWidget {
  const _HighlightedText({
    required this.segments,
    required this.color,
    required this.baseStyle,
    required this.maxLines,
  });

  final List<(String, bool)> segments;
  final Color color;
  final TextStyle baseStyle;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          for (final segment in segments)
            TextSpan(
              text: segment.$1,
              style: segment.$2
                  ? const TextStyle(
                      backgroundColor: AppColors.secondaryContainer,
                      color: AppColors.onSecondaryFixed,
                    )
                  : null,
            ),
        ],
      ),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: baseStyle.copyWith(color: color),
    );
  }
}
