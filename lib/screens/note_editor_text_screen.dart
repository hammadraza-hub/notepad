import 'package:material_ui/material_ui.dart';

import '../screens/edit_profile_screen.dart';
import '../screens/note_editor_checklist_screen.dart';
import '../screens/note_editor_reminder_screen.dart';
import '../theme/app_colors.dart';

class NoteEditorTextScreen extends StatefulWidget {
  const NoteEditorTextScreen({super.key});

  @override
  State<NoteEditorTextScreen> createState() => _NoteEditorTextScreenState();
}

class _NoteEditorTextScreenState extends State<NoteEditorTextScreen> {
  final TextEditingController _titleController = TextEditingController(
    text: 'Weekend Farmers Market & Brunch',
  );
  final TextEditingController _bodyController = TextEditingController(
    text:
        'Pick up fresh sourdough loaf, heirloom tomatoes, honeycrisp apples, and cold-pressed apple cider from the orchard stall.\n'
        "Don't forget to ask Maya about the sourdough starter kit!\n"
        'Grab two iced matcha lattes with oat milk on the way back.',
  );

  static const _tints = <Color>[
    AppColors.secondaryFixed,
    AppColors.errorContainer,
    AppColors.surfaceContainerHighest,
    AppColors.primaryFixed,
    AppColors.tertiaryFixed,
    AppColors.secondaryFixedDim,
  ];
  static const _tintNames = <String>[
    'Buttercup Yellow',
    'Soft Pink',
    'Soft Sky Blue',
    'Mint Green',
    'Lavender Purple',
    'Gentle Peach',
  ];

  bool _showReminder = true;
  bool _pinned = false;
  int _tint = 0;

  @override
  void initState() {
    super.initState();
    _bodyController.addListener(_onBodyChanged);
  }

  @override
  void dispose() {
    _bodyController.removeListener(_onBodyChanged);
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _onBodyChanged() => setState(() {});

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

  String get _metrics {
    final text = _bodyController.text;
    final words = text.trim().isEmpty
        ? 0
        : text.trim().split(RegExp(r'\s+')).length;
    return '${text.length} chars · $words words';
  }

  void _openReminder() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => const NoteEditorReminderScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondaryFixed,
      appBar: _TextEditorHeader(
        pinned: _pinned,
        onBack: () => Navigator.of(context).maybePop(),
        onPin: () {
          setState(() => _pinned = !_pinned);
          _showToast(_pinned ? 'Note pinned' : 'Pin removed');
        },
        onReminder: _openReminder,
        onLock: () => _showToast('Lock toggled'),
        onMore: () => _showToast('More options coming soon'),
        onAvatar: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const EditProfileScreen()),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildNoteCard(),
              const SizedBox(height: 16),
              _buildDock(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _TextEditorFooter(onAction: _onToolAction),
    );
  }

  Widget _buildNoteCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ModeButton(
                        icon: Icons.edit_note,
                        label: 'Text',
                        selected: true,
                        onTap: () {},
                      ),
                      _ModeButton(
                        icon: Icons.checklist,
                        label: 'Checklist',
                        selected: false,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) =>
                                const NoteEditorChecklistScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryFixed,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.local_cafe, size: 14, color: AppColors.secondary),
                      SizedBox(width: 4),
                      Text(
                        'Lifestyle',
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.27,
                          letterSpacing: 0.33,
                          fontWeight: FontWeight.w500,
                          color: AppColors.onSecondaryFixed,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              controller: _titleController,
              style: const TextStyle(
                fontSize: 24,
                height: 1.33,
                letterSpacing: -0.24,
                fontWeight: FontWeight.w600,
                color: AppColors.onSurface,
              ),
              decoration: const InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: 'Title',
                hintStyle: TextStyle(color: AppColors.outline),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              children: [
                const Icon(
                  Icons.schedule,
                  size: 14,
                  color: AppColors.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                const Expanded(
                  child: Text(
                    'Edited today, 10:42 AM',
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.27,
                      letterSpacing: 0.33,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _metrics,
                    style: const TextStyle(
                      fontSize: 11,
                      height: 1.27,
                      letterSpacing: 0.33,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SizedBox(
              height: 224,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: _RuledPaperPainter()),
                  ),
                  TextField(
                    controller: _bodyController,
                    expands: true,
                    maxLines: null,
                    minLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 36 / 16,
                      color: AppColors.onSurface,
                    ),
                    decoration: const InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _PhotoTile(
                          colors: const [
                            AppColors.secondaryFixed,
                            AppColors.primaryFixed,
                          ],
                          icon: Icons.photo_camera,
                          onTap: () => _showToast('Photo preview coming soon'),
                        ),
                        const SizedBox(width: 8),
                        _PhotoTile(
                          colors: const [
                            AppColors.primaryFixed,
                            AppColors.tertiaryFixed,
                          ],
                          icon: Icons.local_cafe,
                          onTap: () => _showToast('Photo preview coming soon'),
                        ),
                        const SizedBox(width: 8),
                        _AddSnapsTile(
                          onTap: () => _showToast('Photo picker coming soon'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_showReminder)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Material(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: _openReminder,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: AppColors.secondaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.alarm_on,
                            size: 16,
                            color: AppColors.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Saturday Morning Market',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              Text(
                                'Tomorrow, 9:00 AM · Sound reminder',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  height: 1.27,
                                  letterSpacing: 0.33,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              setState(() => _showReminder = false),
                          tooltip: 'Dismiss reminder',
                          iconSize: 16,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints.tightFor(
                            width: 28,
                            height: 28,
                          ),
                          icon: const Icon(
                            Icons.close,
                            color: AppColors.onSurfaceVariant,
                          ),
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

  Widget _buildDock() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(32),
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
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
            child: Row(
              children: [
                const Icon(Icons.palette, size: 16, color: AppColors.primary),
                const SizedBox(width: 6),
                const Text(
                  'Canvas tint',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 0.24,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                Text(
                  _tintNames[_tint],
                  style: const TextStyle(
                    fontSize: 11,
                    letterSpacing: 0.33,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < _tints.length; i++)
                  GestureDetector(
                    onTap: () => setState(() => _tint = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _tints[i],
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _tint == i
                                ? _tints[i].withValues(alpha: 0.5)
                                : const Color(0x0D1A2E2B),
                            blurRadius: _tint == i ? 10 : 3,
                            spreadRadius: _tint == i ? 2 : 0,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: _tint == i
                          ? Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: _tints[i],
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 18,
                                color: AppColors.onSecondaryFixed,
                              ),
                            )
                          : Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: _tints[i],
                                shape: BoxShape.circle,
                              ),
                            ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                _DockButton(
                  label: 'Aa',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurfaceVariant,
                  ),
                  tooltip: 'Typography settings',
                  onTap: () => _showToast('Typography settings'),
                ),
                _DockButton(
                  label: 'B',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.onSurfaceVariant,
                  ),
                  tooltip: 'Bold text',
                  onTap: () => _showToast('Bold text'),
                ),
                _DockButton(
                  icon: Icons.format_list_bulleted,
                  tooltip: 'Bulleted list',
                  onTap: () => _showToast('Bulleted list'),
                ),
                _DockButton(
                  icon: Icons.format_strikethrough,
                  tooltip: 'Strikethrough text',
                  onTap: () => _showToast('Strikethrough'),
                ),
                const Spacer(),
                _DockButton(
                  icon: Icons.share,
                  tooltip: 'Share note',
                  onTap: () => _showToast('Share coming soon'),
                ),
                _DockButton(
                  icon: Icons.delete_outline,
                  tooltip: 'Delete note',
                  color: AppColors.error,
                  onTap: () => _showToast('Note moved to trash'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RuledPaperPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.outlineVariant.withValues(alpha: 0.4)
      ..strokeWidth = 1;
    for (var y = 35.0; y < size.height; y += 36) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.colors,
    required this.icon,
    required this.onTap,
  });

  final List<Color> colors;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D1A2E2B),
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: AppColors.inverseSurface.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 12,
                  color: AppColors.inverseOnSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddSnapsTile extends StatelessWidget {
  const _AddSnapsTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0D1A2E2B),
                    blurRadius: 2,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: const Icon(Icons.add, size: 18, color: AppColors.primary),
            ),
            const SizedBox(height: 4),
            const Text(
              'Add snaps',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 0.33,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.onPrimary : AppColors.onSurfaceVariant;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.transparent,
          borderRadius: BorderRadius.circular(999),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: Color(0x0D1A2E2B),
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 0.24,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DockButton extends StatelessWidget {
  const _DockButton({
    this.icon,
    this.label,
    this.style,
    required this.tooltip,
    required this.onTap,
    this.color,
  });

  final IconData? icon;
  final String? label;
  final TextStyle? style;
  final String tooltip;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: SizedBox(
          width: 36,
          height: 36,
          child: Center(
            child: icon != null
                ? Icon(
                    icon,
                    size: 20,
                    color: color ?? AppColors.onSurfaceVariant,
                  )
                : Text(label ?? '', style: style),
          ),
        ),
      ),
    );
  }
}

class _TextEditorHeader extends StatelessWidget implements PreferredSizeWidget {
  const _TextEditorHeader({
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

class _TextEditorFooter extends StatelessWidget {
  const _TextEditorFooter({required this.onAction});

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
                  _FooterIconButton(
                    icon: tool.$1,
                    tooltip: tool.$2,
                    onPressed: () => onAction('${tool.$3} coming soon'),
                  ),
                const Spacer(),
                _FooterIconButton(
                  icon: Icons.undo,
                  tooltip: 'Undo',
                  onPressed: () => onAction('Nothing to undo'),
                ),
                _FooterIconButton(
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

class _FooterIconButton extends StatelessWidget {
  const _FooterIconButton({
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
