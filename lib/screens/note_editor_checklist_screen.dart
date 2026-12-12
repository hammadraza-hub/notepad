import 'package:material_ui/material_ui.dart';

import '../screens/edit_profile_screen.dart';
import '../screens/note_editor_text_screen.dart';
import '../theme/app_colors.dart';

class NoteEditorChecklistScreen extends StatefulWidget {
  const NoteEditorChecklistScreen({super.key});

  @override
  State<NoteEditorChecklistScreen> createState() =>
      _NoteEditorChecklistScreenState();
}

class _NoteEditorChecklistScreenState extends State<NoteEditorChecklistScreen> {
  final TextEditingController _titleController =
      TextEditingController(text: 'Shopping List');
  final TextEditingController _addController = TextEditingController();

  final List<String> _active = <String>[
    'Organic whole milk (2L)',
    'Farm-fresh brown eggs (dozen)',
    'Artisan sourdough bread',
  ];
  final List<String> _completed = <String>[
    'Avocados (3 ripe)',
    'Honeycrisp apples',
    'Cold-pressed olive oil',
  ];

  static const _tints = <Color>[
    AppColors.noteYellow,
    AppColors.notePinkPastel,
    AppColors.noteBluePastel,
    AppColors.noteMintGreen,
    Color(0xFFE1BEE7),
    Color(0xFFFFE0B2),
  ];
  static const _tintNames = <String>[
    'Buttercup Yellow',
    'Soft Rose',
    'Sky Blue',
    'Mint Green',
    'Lilac',
    'Warm Peach',
  ];

  bool _showCompleted = true;
  bool _pinned = false;
  int _tint = 2;

  int get _total => _active.length + _completed.length;

  double get _progress => _total == 0 ? 0 : _completed.length / _total;

  @override
  void dispose() {
    _titleController.dispose();
    _addController.dispose();
    super.dispose();
  }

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

  void _completeItem(int index) {
    setState(() => _completed.add(_active.removeAt(index)));
  }

  void _restoreItem(int index) {
    setState(() => _active.add(_completed.removeAt(index)));
  }

  void _deleteActive(int index) {
    setState(() => _active.removeAt(index));
  }

  void _deleteCompleted(int index) {
    setState(() => _completed.removeAt(index));
  }

  void _addItem() {
    final text = _addController.text.trim();
    if (text.isEmpty) return;
    setState(() => _active.add(text));
    _addController.clear();
  }

  Future<void> _confirmDeleteChecklist() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerLowest,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Delete checklist?'),
        content: const Text(
          'All items will be removed from this note. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.onError,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _active.clear();
      _completed.clear();
    });
    _showToast('Checklist deleted');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondaryFixed,
      appBar: _ChecklistHeader(
        pinned: _pinned,
        onBack: () => Navigator.of(context).maybePop(),
        onPin: () {
          setState(() => _pinned = !_pinned);
          _showToast(_pinned ? 'Note pinned' : 'Pin removed');
        },
        onReminder: () => _showToast('Reminder options coming soon'),
        onLock: () => _showToast('Lock toggled'),
        onMore: () => _showToast('More options coming soon'),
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
              _buildTopRow(),
              const SizedBox(height: 16),
              _buildNoteCard(),
              const SizedBox(height: 16),
              _buildFormatToolbar(),
              const SizedBox(height: 16),
              _buildTintPicker(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _ChecklistFooter(onAction: _showToast),
    );
  }

  Widget _buildTopRow() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHighest,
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
              _ModeButton(
                icon: Icons.notes,
                label: 'Text',
                selected: false,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const NoteEditorTextScreen(),
                  ),
                ),
              ),
              _ModeButton(
                icon: Icons.check_box,
                label: 'Checklist',
                selected: true,
                onTap: () {},
              ),
            ],
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.secondaryFixed,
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
            children: const [
              Icon(Icons.local_mall, size: 16, color: AppColors.secondary),
              SizedBox(width: 6),
              Text(
                'Groceries',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.33,
                  letterSpacing: -0.1,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSecondaryFixed,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNoteCard() {
    return Container(
      padding: const EdgeInsets.all(16),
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
          TextField(
            controller: _titleController,
            style: const TextStyle(
              fontSize: 24,
              height: 1.33,
              letterSpacing: -0.24,
              fontWeight: FontWeight.w700,
              color: AppColors.onSurface,
            ),
            decoration: const InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              hintText: 'Title',
              hintStyle: TextStyle(color: AppColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.schedule,
                size: 14,
                color: AppColors.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              const Expanded(
                child: Text(
                  'Edited today, 11:15 AM',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.27,
                    letterSpacing: 0.33,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              Text(
                '$_total items',
                style: const TextStyle(
                  fontSize: 11,
                  height: 1.27,
                  letterSpacing: 0.33,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ..._buildChecklistBody(),
        ],
      ),
    );
  }

  List<Widget> _buildChecklistBody() {
    return [
      _buildProgress(),
      const SizedBox(height: 16),
      if (_active.isEmpty && _completed.isEmpty)
        _buildEmptyChecklist()
      else ...[
        for (var i = 0; i < _active.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _ActiveItemRow(
              text: _active[i],
              onToggle: () => _completeItem(i),
              onDrag: () => _showToast('Drag to reorder'),
              onDelete: () => _deleteActive(i),
            ),
          ),
        _buildQuickAdd(),
        if (_completed.isNotEmpty) ...[
          const SizedBox(height: 8),
          _buildCompletedSection(),
        ],
      ],
    ];
  }

  Widget _buildProgress() {
    final percent = (_progress * 100).round();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Task Progress',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.33,
                    letterSpacing: 0.24,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
              Text(
                '${_completed.length} of $_total done ($percent%)',
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.33,
                  letterSpacing: 0.24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(999),
            ),
            clipBehavior: Clip.antiAlias,
            child: LayoutBuilder(
              builder: (context, constraints) => Align(
                alignment: Alignment.centerLeft,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(end: _progress),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                  builder: (context, value, child) => Container(
                    width: constraints.maxWidth * value,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyChecklist() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: const [
          Icon(Icons.check_box, size: 32, color: AppColors.outlineVariant),
          SizedBox(height: 8),
          Text(
            'Checklist is empty',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.onSurface,
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Add your first item below.',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAdd() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: _addItem,
            child: Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add,
                size: 16,
                color: AppColors.onPrimary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _addController,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _addItem(),
              style: const TextStyle(
                fontSize: 14,
                height: 1.57,
                color: AppColors.onSurface,
              ),
              decoration: const InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: 'Add an item...',
                hintStyle: TextStyle(color: AppColors.outline),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _addItem,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Return',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.27,
                  letterSpacing: 0.33,
                  color: AppColors.outline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: () => setState(() => _showCompleted = !_showCompleted),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                const Text(
                  'Completed',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 0.24,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${_completed.length}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
                const Spacer(),
                AnimatedRotation(
                  turns: _showCompleted ? 0 : -0.25,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(
                    Icons.expand_more,
                    size: 20,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_showCompleted)
          for (var i = 0; i < _completed.length; i++)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _CompletedItemRow(
                text: _completed[i],
                onToggle: () => _restoreItem(i),
                onDrag: () => _showToast('Drag to reorder'),
                onDelete: () => _deleteCompleted(i),
              ),
            ),
      ],
    );
  }

  Widget _buildFormatToolbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
        children: [
          _FormatButton(
            icon: Icons.text_format,
            tooltip: 'Heading font',
            onTap: () => _showToast('Heading font'),
          ),
          _FormatButton(
            icon: Icons.format_strikethrough,
            tooltip: 'Strikethrough',
            active: true,
            onTap: () => _showToast('Strikethrough toggled'),
          ),
          _FormatButton(
            icon: Icons.format_indent_increase,
            tooltip: 'Increase Indent',
            onTap: () => _showToast('Indent increased'),
          ),
          _FormatButton(
            icon: Icons.format_list_bulleted,
            tooltip: 'Bullet styling',
            onTap: () => _showToast('Bullet styling'),
          ),
          const Spacer(),
          _FormatButton(
            icon: Icons.share,
            tooltip: 'Share checklist',
            color: AppColors.primary,
            onTap: () => _showToast('Share coming soon'),
          ),
          _FormatButton(
            icon: Icons.delete,
            tooltip: 'Delete checklist',
            color: AppColors.error,
            onTap: _confirmDeleteChecklist,
          ),
        ],
      ),
    );
  }

  Widget _buildTintPicker() {
    return Container(
      padding: const EdgeInsets.all(16),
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
          Row(
            children: [
              const Icon(Icons.palette, size: 16, color: AppColors.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Canvas tint · ${_tintNames[_tint]}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    letterSpacing: 0.24,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Theme Default',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 0.33,
                  color: AppColors.outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < _tints.length; i++)
                GestureDetector(
                  onTap: () => setState(() => _tint = i),
                  child: AnimatedScale(
                    scale: _tint == i ? 1.1 : 1,
                    duration: const Duration(milliseconds: 150),
                    child: Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _tints[i],
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0x1A1A2E2B),
                            blurRadius: _tint == i ? 6 : 3,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: _tint == i
                          ? Container(
                              width: 16,
                              height: 16,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                color: AppColors.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 12,
                                color: AppColors.onPrimary,
                              ),
                            )
                          : null,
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryContainer : AppColors.transparent,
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
            Icon(icon, size: 18, color: color),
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

class _ActiveItemRow extends StatelessWidget {
  const _ActiveItemRow({
    required this.text,
    required this.onToggle,
    required this.onDrag,
    required this.onDelete,
  });

  final String text;
  final VoidCallback onToggle;
  final VoidCallback onDrag;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                GestureDetector(
                  onTap: onToggle,
                  child: Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0D1A2E2B),
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 16,
                      color: AppColors.transparent,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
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
          const SizedBox(width: 4),
          _SmallIconButton(
            icon: Icons.drag_indicator,
            tooltip: 'Reorder item',
            onTap: onDrag,
          ),
          _SmallIconButton(
            icon: Icons.close,
            tooltip: 'Delete item',
            onTap: onDelete,
          ),
        ],
      ),
    );
  }
}

class _CompletedItemRow extends StatelessWidget {
  const _CompletedItemRow({
    required this.text,
    required this.onToggle,
    required this.onDrag,
    required this.onDelete,
  });

  final String text;
  final VoidCallback onToggle;
  final VoidCallback onDrag;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.8,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  GestureDetector(
                    onTap: onToggle,
                    child: Container(
                      width: 20,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer,
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0D1A2E2B),
                            blurRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.check,
                        size: 15,
                        color: AppColors.onPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.57,
                        color: AppColors.outline,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            _SmallIconButton(
              icon: Icons.drag_indicator,
              tooltip: 'Reorder item',
              color: AppColors.outline,
              onTap: onDrag,
            ),
            _SmallIconButton(
              icon: Icons.close,
              tooltip: 'Delete item',
              color: AppColors.outline,
              onTap: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallIconButton extends StatelessWidget {
  const _SmallIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.color = AppColors.outline,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      tooltip: tooltip,
      iconSize: 18,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 32, height: 32),
      icon: Icon(icon, color: color),
    );
  }
}

class _FormatButton extends StatelessWidget {
  const _FormatButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.active = false,
    this.color,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool active;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: active
            ? AppColors.surfaceContainerHighest
            : AppColors.transparent,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onTap,
        tooltip: tooltip,
        iconSize: 20,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(width: 36, height: 36),
        icon: Icon(
          icon,
          color: color ?? (active ? AppColors.primary : AppColors.onSurfaceVariant),
        ),
      ),
    );
  }
}

class _ChecklistHeader extends StatelessWidget implements PreferredSizeWidget {
  const _ChecklistHeader({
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

class _ChecklistFooter extends StatelessWidget {
  const _ChecklistFooter({required this.onAction});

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
