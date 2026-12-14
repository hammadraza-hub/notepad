import 'package:material_ui/material_ui.dart';

import '../screens/archive_screen.dart';
import '../screens/edit_profile_screen.dart';
import '../screens/notepad_screen.dart';
import '../screens/note_editor_reminder_screen.dart';
import '../screens/search_screen.dart';
import '../theme/app_colors.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarNote {
  const _CalendarNote({
    required this.title,
    required this.accent,
    required this.bellIcon,
    required this.bellColor,
    required this.time,
    required this.timeColor,
    required this.meta,
    required this.body,
  });

  final String title;
  final Color accent;
  final IconData bellIcon;
  final Color bellColor;
  final String time;
  final Color timeColor;
  final String meta;
  final String body;
}

class _CalendarScreenState extends State<CalendarScreen> {
  static const _weekdayShort = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  static const _weekdayLong = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  static const _monthsLong = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const Map<int, List<Color>> _marchDots = <int, List<Color>>{
    1: [AppColors.secondaryFixedDim],
    3: [AppColors.primaryFixedDim],
    5: [AppColors.errorContainer, AppColors.secondaryFixed],
    7: [AppColors.primaryFixed],
    9: [AppColors.tertiaryFixed],
    11: [AppColors.secondaryFixed],
    12: [
      AppColors.secondaryContainer,
      AppColors.primaryFixedDim,
      AppColors.tertiaryFixed,
    ],
    14: [AppColors.secondaryFixedDim],
    15: [AppColors.primary],
    17: [AppColors.tertiaryFixedDim],
    19: [AppColors.secondaryFixed, AppColors.primaryFixed],
    21: [AppColors.errorContainer],
    23: [AppColors.secondaryContainer],
    25: [AppColors.primaryFixed],
    27: [AppColors.tertiaryFixed],
    29: [AppColors.secondaryFixed],
    31: [AppColors.primaryFixed],
  };

  static const _notes = <_CalendarNote>[
    _CalendarNote(
      title: 'Weekend Farmers Market Prep',
      accent: AppColors.secondaryContainer,
      bellIcon: Icons.notifications_active,
      bellColor: AppColors.secondary,
      time: '9:00 AM',
      timeColor: AppColors.secondaryContainer,
      meta: 'Sound reminder · Personal',
      body: 'Review heirloom seed suppliers and shopping list. Check for Meyer lemons, raw clover honey, and rustic sourdough baguettes.',
    ),
    _CalendarNote(
      title: 'Product Design Sync',
      accent: AppColors.primaryFixedDim,
      bellIcon: Icons.notifications,
      bellColor: AppColors.primary,
      time: '11:30 AM',
      timeColor: AppColors.primary,
      meta: 'Work · Google Meet',
      body: 'Review Material 3 token migrations and typography scales. Walk through the delightful spring haptics demo with the mobile team.',
    ),
    _CalendarNote(
      title: 'Pick up Sourdough & Matcha',
      accent: AppColors.tertiaryFixed,
      bellIcon: Icons.notifications,
      bellColor: AppColors.tertiary,
      time: '4:15 PM',
      timeColor: AppColors.tertiary,
      meta: 'Errand · High priority',
      body: 'Call ahead to artisan bakery on 4th Ave to reserve the sesame loaf and ceremonial grade matcha tin.',
    ),
  ];

  final DateTime _today = DateTime(2025, 3, 15);
  DateTime _month = DateTime(2025, 3);
  DateTime _selected = DateTime(2025, 3, 12);
  int _view = 0;

  List<DateTime> get _gridDays {
    final first = DateTime(_month.year, _month.month, 1);
    final start = first.subtract(Duration(days: first.weekday - 1));
    return List<DateTime>.generate(42, (i) => start.add(Duration(days: i)));
  }

  List<Color> _dotsFor(DateTime date) {
    if (date.year == 2025 && date.month == 3) {
      return _marchDots[date.day] ?? const <Color>[];
    }
    return const <Color>[];
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool get _selectedHasNotes =>
      _selected.year == 2025 && _selected.month == 3 && _selected.day == 12;

  String get _displayedMonth =>
      '${_monthsLong[_month.month - 1]} ${_month.year}';

  String get _selectedLabel =>
      '${_weekdayLong[_selected.weekday - 1]}, ${_selected.day} ${_monthsLong[_selected.month - 1]}';

  String get _shortSelected =>
      '${_monthsLong[_selected.month - 1]} ${_selected.day}';

  void _showToast(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.inverseSurface,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 96),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
        content: Text(
          message,
          style: const TextStyle(
            fontSize: 14,
            height: 1.57,
            color: AppColors.inverseOnSurface,
          ),
        ),
      ),
    );
  }

  Future<void> _pickMonth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _month,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030, 12, 31),
      helpText: 'Jump to month',
    );
    if (picked == null || !mounted) return;
    setState(() => _month = DateTime(picked.year, picked.month));
  }

  void _selectDay(DateTime date) {
    setState(() {
      if (date.month != _month.month || date.year != _month.year) {
        _month = DateTime(date.year, date.month);
      }
      _selected = date;
    });
  }

  void _jumpToToday() {
    setState(() {
      _month = DateTime(_today.year, _today.month);
      _selected = _today;
      _view = 0;
    });
  }

  void _openEditor() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => const NoteEditorReminderScreen(),
      ),
    );
  }

  void _onBottomNav(String label) {
    switch (label) {
      case 'Notes':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const NotepadScreen()),
        );
      case 'Archive':
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const ArchiveScreen()),
        );
      case 'Reminders':
        _showToast('Reminders coming soon');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _CalendarHeader(
        onToday: _jumpToToday,
        onSearch: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const SearchScreen()),
        ),
        onAvatar: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => const EditProfileScreen(),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openEditor,
        backgroundColor: AppColors.secondaryContainer,
        foregroundColor: AppColors.onSecondaryContainer,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.edit, size: 28),
      ),
      bottomNavigationBar: _CalendarBottomNav(onSelect: _onBottomNav),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildCalendarContext(),
              const SizedBox(height: 16),
              if (_view == 0) _buildCalendarCard() else _buildViewPlaceholder(),
              const SizedBox(height: 16),
              _buildNotesSection(),
              const SizedBox(height: 16),
              _buildQuickCapture(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarContext() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Calendar',
                    style: TextStyle(
                      fontSize: 24,
                      height: 1.33,
                      letterSpacing: -0.24,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'Spring 2025',
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.27,
                        letterSpacing: 0.33,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              const Text(
                'Your thoughts, mapped to time',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        _buildViewToggle(),
      ],
    );
  }

  Widget _buildViewToggle() {
    const labels = ['Month', 'Week', 'Agenda'];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < labels.length; i++)
            GestureDetector(
              onTap: () => setState(() => _view = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _view == i
                      ? AppColors.surfaceContainerLowest
                      : AppColors.transparent,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: _view == i
                      ? const [
                          BoxShadow(
                            color: Color(0x0D1A2E2B),
                            blurRadius: 4,
                            offset: Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  labels[i],
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.33,
                    letterSpacing: 0.24,
                    fontWeight: _view == i ? FontWeight.w600 : FontWeight.w500,
                    color: _view == i
                        ? AppColors.primary
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCalendarCard() {
    final days = _gridDays;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F1A2E2B),
            blurRadius: 12,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              InkWell(
                onTap: _pickMonth,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _displayedMonth,
                        style: const TextStyle(
                          fontSize: 18,
                          height: 1.33,
                          letterSpacing: -0.18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down,
                        size: 20,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              _MonthArrow(
                icon: Icons.chevron_left,
                tooltip: 'Previous Month',
                onTap: () => setState(
                  () => _month = DateTime(_month.year, _month.month - 1),
                ),
              ),
              _MonthArrow(
                icon: Icons.chevron_right,
                tooltip: 'Next Month',
                onTap: () => setState(
                  () => _month = DateTime(_month.year, _month.month + 1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final label in _weekdayShort)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.27,
                        letterSpacing: 0.33,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurfaceVariant.withValues(
                          alpha: 0.75,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          for (var row = 0; row < 6; row++)
            Row(
              children: [
                for (var col = 0; col < 7; col++)
                  Expanded(child: _buildDayCell(days[row * 7 + col])),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildDayCell(DateTime date) {
    final inMonth = date.month == _month.month && date.year == _month.year;
    final selected = _isSameDay(date, _selected);
    final today = _isSameDay(date, _today);
    final dots = _dotsFor(date);

    return Opacity(
      opacity: inMonth ? 1 : 0.4,
      child: InkWell(
        onTap: () => _selectDay(date),
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 48,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: selected
                    ? BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      )
                    : today
                    ? const BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        shape: BoxShape.circle,
                      )
                    : null,
                child: Text(
                  '${date.day}',
                  style: TextStyle(
                    fontSize: selected || today ? 16 : 14,
                    height: 1.375,
                    fontWeight: selected || today
                        ? FontWeight.w600
                        : FontWeight.w400,
                    color: selected
                        ? AppColors.onPrimary
                        : today
                        ? AppColors.primary
                        : inMonth
                        ? AppColors.onSurface
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 6,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final dot in dots)
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.symmetric(horizontal: 1),
                        decoration: BoxDecoration(
                          color: dot,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildViewPlaceholder() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.calendar_month,
              size: 24,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${_view == 1 ? 'Week' : 'Agenda'} view is coming soon',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      _selectedLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.33,
                        letterSpacing: -0.18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${_selectedHasNotes ? _notes.length : 0} notes',
                          style: const TextStyle(
                            fontSize: 11,
                            height: 1.27,
                            letterSpacing: 0.33,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => _showToast('Filters coming soon'),
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.tune, size: 18, color: AppColors.primary),
                    SizedBox(width: 2),
                    Text(
                      'Filter',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (_selectedHasNotes) ...[
          for (var i = 0; i < _notes.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _CalendarNoteCard(note: _notes[i], onTap: _openEditor),
            ),
          const SizedBox(height: 6),
          _buildAllDoneHint(),
        ] else
          _buildNoNotesHint(),
      ],
    );
  }

  Widget _buildAllDoneHint() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.spa, size: 20, color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          const Text(
            "That's everything for today",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 260),
            child: Text(
              'No more notes scheduled for $_shortSelected. Tap below to capture a fleeting spark.',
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

  Widget _buildNoNotesHint() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.spa, size: 20, color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          const Text(
            'Nothing scheduled for this day',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 260),
            child: const Text(
              'Tap the create button to capture a fleeting spark.',
              textAlign: TextAlign.center,
              style: TextStyle(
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

  Widget _buildQuickCapture() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add_task,
              size: 18,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Add checklist item',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
                Text(
                  'Quickly attach to $_shortSelected',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: AppColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(999),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () =>
                  _showToast('Checklist item added to $_shortSelected'),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(
                  'Create',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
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

class _CalendarHeader extends StatelessWidget implements PreferredSizeWidget {
  const _CalendarHeader({
    required this.onToday,
    required this.onSearch,
    required this.onAvatar,
  });

  final VoidCallback onToday;
  final VoidCallback onSearch;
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Image.asset(
                  'assets/images/notepad_logo.webp',
                  width: 28,
                  height: 28,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.spa,
                  size: 20,
                  color: AppColors.onPrimary,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'NoteNest',
                style: TextStyle(
                  fontSize: 20,
                  height: 1.4,
                  letterSpacing: -0.2,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
              const Spacer(),
              Material(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(999),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onToday,
                  child: SizedBox(
                    height: 36,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.today, size: 18, color: AppColors.primary),
                          SizedBox(width: 4),
                          Text(
                            'Today',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                onPressed: onSearch,
                tooltip: 'Search notes',
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.search,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 2),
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

class _MonthArrow extends StatelessWidget {
  const _MonthArrow({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      tooltip: tooltip,
      iconSize: 20,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 32, height: 32),
      icon: Icon(icon, color: AppColors.onSurfaceVariant),
    );
  }
}

class _CalendarNoteCard extends StatelessWidget {
  const _CalendarNoteCard({required this.note, required this.onTap});

  final _CalendarNote note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      elevation: 1,
      shadowColor: const Color(0x0D1A2E2B),
      child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 8, color: note.accent),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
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
                          Icon(note.bellIcon, size: 18, color: note.bellColor),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.alarm,
                                  size: 13,
                                  color: note.timeColor,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  note.time,
                                  style: TextStyle(
                                    fontSize: 11,
                                    height: 1.27,
                                    letterSpacing: 0.33,
                                    fontWeight: FontWeight.w600,
                                    color: note.timeColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              note.meta,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                height: 1.27,
                                letterSpacing: 0.33,
                                fontWeight: FontWeight.w500,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        note.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.57,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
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

class _CalendarBottomNav extends StatelessWidget {
  const _CalendarBottomNav({required this.onSelect});

  final ValueChanged<String> onSelect;

  static const _items = <(String, IconData)>[
    ('Notes', Icons.description),
    ('Calendar', Icons.calendar_month),
    ('Reminders', Icons.notifications),
    ('Archive', Icons.archive),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.9),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A1A2E2B),
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (var i = 0; i < _items.length; i++)
                _NavItem(
                  label: _items[i].$1,
                  icon: _items[i].$2,
                  active: i == 1,
                  onTap: () => onSelect(_items[i].$1),
                ),
            ],
          ),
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
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 72,
        height: 56,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: active
                    ? AppColors.surfaceContainerHigh
                    : AppColors.transparent,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Icon(icon, size: 24, color: color),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                height: 1.27,
                letterSpacing: 0.33,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
