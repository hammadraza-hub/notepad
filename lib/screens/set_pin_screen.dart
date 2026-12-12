import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class SetPinScreen extends StatefulWidget {
  const SetPinScreen({super.key});

  @override
  State<SetPinScreen> createState() => _SetPinScreenState();
}

class _SetPinScreenState extends State<SetPinScreen>
    with SingleTickerProviderStateMixin {
  int _step = 1;
  String _pin = '';
  String _initialPin = '';
  bool _error = false;
  bool _completed = false;

  late final AnimationController _shakeController;
  late final Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _shakeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 8.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 8.0, end: -8.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -8.0, end: 6.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 6.0, end: -6.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -6.0, end: 0.0), weight: 1),
    ]).animate(_shakeController);
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  String get _badgeText {
    if (_completed) return 'Security Setup Complete';
    return _step == 1 ? 'Step 1 of 2: Enter new PIN' : 'Step 2 of 2: Confirm PIN';
  }

  String get _heading {
    if (_completed) return 'Note Protected!';
    return _step == 1 ? 'Create a 4-digit PIN' : 'Confirm your PIN';
  }

  String get _subheading {
    if (_completed) {
      return 'Your secret vault is now safeguarded with your new PIN.';
    }
    if (_error) return "PINs didn't match. Please try confirming again.";
    return _step == 1
        ? 'Choose a memorable PIN to protect your private notes and sensitive ideas'
        : 'Re-enter the 4-digit code to securely finalize setup';
  }

  void _onDigit(int digit) {
    if (_completed || _pin.length >= 4) return;

    setState(() {
      _error = false;
      _pin = '$_pin$digit';
    });

    if (_pin.length != 4) return;

    if (_step == 1) {
      Future<void>.delayed(const Duration(milliseconds: 250), () {
        if (!mounted) return;
        setState(() {
          _initialPin = _pin;
          _pin = '';
          _step = 2;
        });
      });
      return;
    }

    if (_pin == _initialPin) {
      Future<void>.delayed(const Duration(milliseconds: 200), () {
        if (!mounted) return;
        setState(() => _completed = true);
        Future<void>.delayed(const Duration(milliseconds: 900), () {
          if (!mounted) return;
          Navigator.of(context).maybePop();
        });
      });
    } else {
      Future<void>.delayed(const Duration(milliseconds: 200), () {
        if (!mounted) return;
        setState(() => _error = true);
        _shakeController.forward(from: 0);
        Future<void>.delayed(const Duration(milliseconds: 800), () {
          if (!mounted) return;
          setState(() {
            _error = false;
            _pin = '';
          });
        });
      });
    }
  }

  void _onBackspace() {
    if (_completed || _pin.isEmpty) return;
    setState(() {
      _error = false;
      _pin = _pin.substring(0, _pin.length - 1);
    });
  }

  void _showHelp() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerLowest,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'PIN security tip',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.onSurface,
          ),
        ),
        content: const Text(
          'Avoid repetitive numbers like 1111 or simple sequences like 1234 for better security.',
          style: TextStyle(
            fontSize: 14,
            height: 1.5,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  Color _dotColor(int index) {
    if (_completed) return AppColors.primaryContainer;
    if (_error) return AppColors.error;
    if (index < _pin.length) return AppColors.secondaryContainer;
    return AppColors.surfaceContainerHighest;
  }

  bool _dotActive(int index) => _completed || index < _pin.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _PinHeader(
        onBack: () => Navigator.of(context).maybePop(),
        onMore: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('More options will be added soon')),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            children: [
              _StepBadge(text: _badgeText, completed: _completed),
              const SizedBox(height: 16),
              const _ShieldEmblem(),
              const SizedBox(height: 16),
              Text(
                _heading,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  height: 1.33,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.24,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 280),
                child: Text(
                  _subheading,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.57,
                    color: _error
                        ? AppColors.error
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AnimatedBuilder(
                animation: _shakeAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(_shakeAnimation.value, 0),
                    child: child,
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < 4; i++)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: _dotActive(i) ? 20 : 16,
                          height: _dotActive(i) ? 20 : 16,
                          decoration: BoxDecoration(
                            color: _dotColor(i),
                            shape: BoxShape.circle,
                            boxShadow: _dotActive(i)
                                ? [
                                    BoxShadow(
                                      color: _dotColor(i).withValues(alpha: 0.5),
                                      blurRadius: 6,
                                    ),
                                  ]
                                : null,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 320),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _PinKey(digit: 1, onTap: _onDigit),
                        _PinKey(digit: 2, letters: 'ABC', onTap: _onDigit),
                        _PinKey(digit: 3, letters: 'DEF', onTap: _onDigit),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _PinKey(digit: 4, letters: 'GHI', onTap: _onDigit),
                        _PinKey(digit: 5, letters: 'JKL', onTap: _onDigit),
                        _PinKey(digit: 6, letters: 'MNO', onTap: _onDigit),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _PinKey(digit: 7, letters: 'PQRS', onTap: _onDigit),
                        _PinKey(digit: 8, letters: 'TUV', onTap: _onDigit),
                        _PinKey(digit: 9, letters: 'WXYZ', onTap: _onDigit),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: 72,
                          height: 72,
                          child: IconButton(
                            onPressed: _showHelp,
                            tooltip: 'Security PIN help',
                            icon: const Icon(
                              Icons.help_outline,
                              size: 22,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        _PinKey(digit: 0, letters: '+', onTap: _onDigit),
                        SizedBox(
                          width: 72,
                          height: 72,
                          child: IconButton(
                            onPressed: _onBackspace,
                            tooltip: 'Delete last digit',
                            icon: const Icon(
                              Icons.backspace,
                              size: 26,
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const _SecurityBanner(),
              const SizedBox(height: 24),
              Container(
                width: 128,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.outlineVariant.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PinHeader extends StatelessWidget implements PreferredSizeWidget {
  const _PinHeader({required this.onBack, required this.onMore});

  final VoidCallback onBack;
  final VoidCallback onMore;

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
              const Expanded(
                child: Text(
                  'Set PIN',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.33,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
              ),
              IconButton(
                onPressed: onMore,
                tooltip: 'More options',
                icon: const Icon(
                  Icons.more_vert,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepBadge extends StatelessWidget {
  const _StepBadge({required this.text, required this.completed});

  final String text;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140A1F1C),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: completed
                  ? AppColors.primaryContainer
                  : AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              height: 1.33,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
              color: AppColors.primaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class _ShieldEmblem extends StatelessWidget {
  const _ShieldEmblem();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryContainer.withValues(alpha: 0.2),
            AppColors.secondaryContainer.withValues(alpha: 0.2),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryContainer.withValues(alpha: 0.1),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.shield, size: 38, color: AppColors.primary),
      ),
    );
  }
}

class _PinKey extends StatelessWidget {
  const _PinKey({
    required this.digit,
    required this.onTap,
    this.letters,
  });

  final int digit;
  final String? letters;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLow,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onTap(digit),
        child: SizedBox(
          width: 72,
          height: 72,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$digit',
                style: const TextStyle(
                  fontSize: 20,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
              if (letters != null)
                Text(
                  letters!,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.2,
                    letterSpacing: 1.5,
                    color: AppColors.outline,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecurityBanner extends StatelessWidget {
  const _SecurityBanner();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 340),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D1A2E2B),
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 2),
              child: Icon(
                Icons.verified_user,
                size: 20,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'On-Device Cryptography',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.24,
                      color: AppColors.onSurface,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Your PIN encrypts locked notes locally. NoteNest never stores your plain text PIN.',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.3,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
