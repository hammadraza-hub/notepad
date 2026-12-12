import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../screens/edit_profile_screen.dart';
import '../screens/note_editor_checklist_screen.dart';
import '../theme/app_colors.dart';

class NoteEditorReminderScreen extends StatefulWidget {
  const NoteEditorReminderScreen({super.key});

  @override
  State<NoteEditorReminderScreen> createState() =>
      _NoteEditorReminderScreenState();
}

class _NoteEditorReminderScreenState extends State<NoteEditorReminderScreen> {
  static const _quickPicks = <(String, String, String)>[
    ('Later today', 'Today, 12 Mar', '05:00 PM'),
    ('Tomorrow morning', 'Tomorrow, 13 Mar', '09:00 AM'),
    ('Next week', 'Mon, 19 Mar', '09:00 AM'),
  ];

  static const _repeatOptions = <String>['Once', 'Daily', 'Weekly'];

  int _quickPick = 1;
  int _repeat = 0;
  String _date = 'Tomorrow, 13 Mar';
  String _time = '09:00 AM';
  bool _pinned = false;

  void _showToast(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.inverseSurface,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 80),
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

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 3650)),
    );
    if (picked == null || !mounted) return;
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    setState(() {
      _date =
          '${weekdays[picked.weekday - 1]}, ${picked.day} ${months[picked.month - 1]}';
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked == null || !mounted) return;
    final hour = picked.hourOfPeriod == 0 ? 12 : picked.hourOfPeriod;
    final minute = picked.minute.toString().padLeft(2, '0');
    final period = picked.period == DayPeriod.am ? 'AM' : 'PM';
    setState(() => _time = '$hour:$minute $period');
  }

  void _onToolAction(String label) {
    if (label.startsWith('Checklist')) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (context) => const NoteEditorChecklistScreen(),
        ),
      );
      return;
    }
    _showToast(label);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondaryFixed,
      appBar: _EditorHeader(
        pinned: _pinned,
        onBack: () => Navigator.of(context).maybePop(),
        onPin: () {
          setState(() => _pinned = !_pinned);
          _showToast(_pinned ? 'Note pinned' : 'Pin removed');
        },
        onReminder: () => _showToast('Reminder options are open'),
        onLock: () => _showToast('Lock toggled'),
        onMore: () => _showToast('More options coming soon'),
        onAvatar: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const EditProfileScreen()),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Opacity(
                opacity: 0.45,
                child: IgnorePointer(child: _buildDimmedNote()),
              ),
            ),
            _buildSheet(),
          ],
        ),
      ),
      bottomNavigationBar: _EditorToolbar(onAction: _onToolAction),
    );
  }

  Widget _buildDimmedNote() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text(
                'Errands',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.27,
                  letterSpacing: 0.33,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSecondaryContainer,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text(
                'Saturday',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.27,
                  letterSpacing: 0.33,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSecondaryFixed,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Weekend Farmers Market',
          style: TextStyle(
            fontSize: 28,
            height: 36 / 28,
            letterSpacing: -0.28,
            fontWeight: FontWeight.w700,
            color: AppColors.onSecondaryFixed,
          ),
        ),
        const SizedBox(height: 16),
        _checklistLine(true, 'Bring reusable canvas totes'),
        const SizedBox(height: 8),
        _checklistLine(false, 'Heirloom tomatoes & fresh basil'),
        const SizedBox(height: 8),
        _checklistLine(false, "Sourdough loaf from Miller's"),
        const SizedBox(height: 8),
        _checklistLine(false, 'Local wildflower honey'),
        const SizedBox(height: 16),
        Text(
          'Meet Maya near the flower stall around 9:30 AM before the cinnamon rolls sell out.',
          style: TextStyle(
            fontSize: 14,
            height: 22 / 14,
            color: AppColors.onSecondaryFixed.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }

  Widget _checklistLine(bool checked, String text) {
    return Row(
      children: [
        Icon(
          checked ? Icons.check_box : Icons.check_box_outline_blank,
          size: 20,
          color: checked
              ? AppColors.primary
              : AppColors.onSecondaryFixed.withValues(alpha: 0.7),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              height: 26 / 16,
              color: checked
                  ? AppColors.onSecondaryFixed.withValues(alpha: 0.6)
                  : AppColors.onSecondaryFixed,
              decoration: checked ? TextDecoration.lineThrough : null,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSheet() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          color: AppColors.onSurface.withValues(alpha: 0.35),
          padding: const EdgeInsets.only(top: 24),
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x1A1A2E2B),
                  blurRadius: 16,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.outlineVariant.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildSheetHeader(),
                const SizedBox(height: 24),
                _buildQuickPicks(),
                const SizedBox(height: 24),
                _buildDateRow(),
                const SizedBox(height: 8),
                _buildTimeRow(),
                const SizedBox(height: 24),
                _buildRepeat(),
                const SizedBox(height: 24),
                _buildActions(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSheetHeader() {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primaryFixed.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.notifications_active,
            size: 20,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: Text(
            'Set reminder',
            style: TextStyle(
              fontSize: 20,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'Farmers Market',
            style: TextStyle(
              fontSize: 11,
              height: 1.27,
              letterSpacing: 0.33,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickPicks() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (var i = 0; i < _quickPicks.length; i++)
          GestureDetector(
            onTap: () => setState(() {
              _quickPick = i;
              _date = _quickPicks[i].$2;
              _time = _quickPicks[i].$3;
            }),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: _quickPick == i
                    ? AppColors.primaryFixed
                    : AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(999),
                boxShadow: _quickPick == i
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
                _quickPicks[i].$1,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.33,
                  letterSpacing: 0.24,
                  fontWeight: FontWeight.w500,
                  color: _quickPick == i
                      ? AppColors.onPrimaryFixed
                      : AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDateRow() {
    return _SelectorRow(
      icon: Icons.calendar_today,
      label: _date,
      onTap: _pickDate,
    );
  }

  Widget _buildTimeRow() {
    return _SelectorRow(
      icon: Icons.schedule,
      label: _time,
      onTap: _pickTime,
    );
  }

  Widget _buildRepeat() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Repeat',
          style: TextStyle(
            fontSize: 14,
            height: 1.43,
            letterSpacing: 0.14,
            fontWeight: FontWeight.w600,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < _repeatOptions.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _repeat = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: _repeat == i
                          ? AppColors.primaryContainer
                          : AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: _repeat == i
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
                      _repeatOptions[i],
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.43,
                        letterSpacing: 0.14,
                        fontWeight: FontWeight.w600,
                        color: _repeat == i
                            ? AppColors.onPrimary
                            : AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildActions() {
    return Row(
      children: [
        TextButton(
          onPressed: () => _showToast('Reminder removed'),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.error,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: const Text(
            'Remove reminder',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.14,
            ),
          ),
        ),
        const Spacer(),
        Material(
          color: AppColors.primaryContainer,
          borderRadius: BorderRadius.circular(16),
          elevation: 2,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _showToast('Reminder saved'),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              child: Text(
                'Save',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.43,
                  letterSpacing: 0.14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onPrimary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _EditorHeader extends StatelessWidget implements PreferredSizeWidget {
  const _EditorHeader({
    required this.pinned,
    required this.onBack,
    required this.onPin,
    required this.onReminder,
    required this.onLock,
    required this.onMore,
    required this.onAvatar,
  });

  final bool pinned;
  final VoidCallback onBack;
  final VoidCallback onPin;
  final VoidCallback onReminder;
  final VoidCallback onLock;
  final VoidCallback onMore;
  final VoidCallback onAvatar;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.secondaryFixed.withValues(alpha: 0.9),
      padding: EdgeInsets.only(top: MediaQuery.viewPaddingOf(context).top),
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              _HeaderIconButton(
                icon: Icons.arrow_back,
                tooltip: 'Go back',
                onPressed: onBack,
                color: AppColors.onSurface,
              ),
              const SizedBox(width: 4),
              const Expanded(
                child: Text(
                  'Note Editor',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.375,
                    letterSpacing: -0.2,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
              _HeaderIconButton(
                icon: Icons.push_pin,
                tooltip: 'Pin note',
                onPressed: onPin,
                color: pinned ? AppColors.primary : AppColors.onSurfaceVariant,
              ),
              _HeaderIconButton(
                icon: Icons.notifications,
                tooltip: 'Set reminder',
                onPressed: onReminder,
                color: AppColors.onSurfaceVariant,
              ),
              _HeaderIconButton(
                icon: Icons.lock,
                tooltip: 'Lock note',
                onPressed: onLock,
                color: AppColors.onSurfaceVariant,
              ),
              _HeaderIconButton(
                icon: Icons.more_vert,
                tooltip: 'More options',
                onPressed: onMore,
                color: AppColors.onSurfaceVariant,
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

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    required this.color,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      iconSize: 22,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 40, height: 40),
      icon: Icon(icon, color: color),
    );
  }
}

class _SelectorRow extends StatelessWidget {
  const _SelectorRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 22, color: AppColors.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.375,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                size: 20,
                color: AppColors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditorToolbar extends StatelessWidget {
  const _EditorToolbar({required this.onAction});

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    const tools = <(IconData, String, String)>[
      (Icons.check_box, 'Checklist mode', 'Checklist'),
      (Icons.text_fields, 'Format text', 'Text formatting'),
      (Icons.palette, 'Color palette', 'Color palette'),
      (Icons.image, 'Add attachment', 'Attachments'),
      (Icons.mic, 'Audio recording', 'Audio recording'),
    ];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondaryFixed.withValues(alpha: 0.95),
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
          height: 56,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                for (final tool in tools)
                  _ToolbarIconButton(
                    icon: tool.$1,
                    tooltip: tool.$2,
                    onPressed: () => onAction('${tool.$3} coming soon'),
                  ),
                const Spacer(),
                _ToolbarIconButton(
                  icon: Icons.undo,
                  tooltip: 'Undo',
                  onPressed: () => onAction('Nothing to undo'),
                ),
                _ToolbarIconButton(
                  icon: Icons.redo,
                  tooltip: 'Redo',
                  onPressed: () => onAction('Nothing to redo'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolbarIconButton extends StatelessWidget {
  const _ToolbarIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      iconSize: 22,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 40, height: 40),
      icon: Icon(icon, color: AppColors.onSurfaceVariant),
    );
  }
}
