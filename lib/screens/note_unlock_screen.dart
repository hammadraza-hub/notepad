import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class NoteUnlockScreen extends StatefulWidget {
  const NoteUnlockScreen({super.key});

  @override
  State<NoteUnlockScreen> createState() => _NoteUnlockScreenState();
}

class _NoteUnlockScreenState extends State<NoteUnlockScreen> {
  String _pin = '';

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _onDigit(int digit) {
    if (_pin.length >= 4) return;
    setState(() => _pin = '$_pin$digit');
    if (_pin.length == 4) {
      _showMessage('Note unlocked');
      Future<void>.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;
        Navigator.of(context).pop(true);
      });
    }
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: -96,
              left: 0,
              right: 0,
              child: Center(
                child: _GlowOrb(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  size: 320,
                ),
              ),
            ),
            Positioned(
              top: 260,
              right: -80,
              child: _GlowOrb(
                color: AppColors.secondaryContainer.withValues(alpha: 0.1),
                size: 256,
              ),
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  _UnlockHeader(
                    onClose: () => Navigator.of(context).pop(false),
                    onMore: () => _showMessage('More options will be added soon'),
                  ),
                  const SizedBox(height: 8),
                  const _LockHero(),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < 4; i++)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: _PinDot(filled: i < _pin.length),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 320),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _NumberKey(digit: 1, onTap: _onDigit),
                                _NumberKey(
                                  digit: 2,
                                  letters: 'ABC',
                                  onTap: _onDigit,
                                ),
                                _NumberKey(
                                  digit: 3,
                                  letters: 'DEF',
                                  onTap: _onDigit,
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _NumberKey(
                                  digit: 4,
                                  letters: 'GHI',
                                  onTap: _onDigit,
                                ),
                                _NumberKey(
                                  digit: 5,
                                  letters: 'JKL',
                                  onTap: _onDigit,
                                ),
                                _NumberKey(
                                  digit: 6,
                                  letters: 'MNO',
                                  onTap: _onDigit,
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _NumberKey(
                                  digit: 7,
                                  letters: 'PQRS',
                                  onTap: _onDigit,
                                ),
                                _NumberKey(
                                  digit: 8,
                                  letters: 'TUV',
                                  onTap: _onDigit,
                                ),
                                _NumberKey(
                                  digit: 9,
                                  letters: 'WXYZ',
                                  onTap: _onDigit,
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _IconKey(
                                  icon: Icons.fingerprint,
                                  iconSize: 28,
                                  color: AppColors.secondary,
                                  tooltip: 'Authenticate with fingerprint',
                                  onTap: () => _showMessage(
                                    'Biometric unlock is not available yet',
                                  ),
                                ),
                                _NumberKey(
                                  digit: 0,
                                  letters: '+',
                                  onTap: _onDigit,
                                ),
                                _IconKey(
                                  icon: Icons.backspace,
                                  iconSize: 26,
                                  color: AppColors.onSurfaceVariant,
                                  tooltip: 'Delete last digit',
                                  onTap: _onBackspace,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _UnlockFooter(
                    onForgotPin: () =>
                        _showMessage('PIN recovery will be added soon'),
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

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}

class _UnlockHeader extends StatelessWidget {
  const _UnlockHeader({required this.onClose, required this.onMore});

  final VoidCallback onClose;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          _HeaderButton(icon: Icons.close, tooltip: 'Close', onTap: onClose),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock, size: 15, color: AppColors.primary),
                SizedBox(width: 6),
                Text(
                  'Locked Note',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.24,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          _HeaderButton(
            icon: Icons.more_vert,
            tooltip: 'Help & options',
            onTap: onMore,
          ),
        ],
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerHigh.withValues(alpha: 0.4),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, size: 20, color: AppColors.onSurface),
          ),
        ),
      ),
    );
  }
}

class _LockHero extends StatelessWidget {
  const _LockHero();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 80,
                height: 80,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh.withValues(alpha: 0.8),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      blurRadius: 24,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock,
                    size: 30,
                    color: AppColors.secondaryContainer,
                  ),
                ),
              ),
              Positioned(
                bottom: -2,
                right: 0,
                child: Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.secondaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shield,
                    size: 13,
                    color: AppColors.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'This note is locked',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              height: 1.33,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.24,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Enter your PIN to open',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.57,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _PinDot extends StatelessWidget {
  const _PinDot({required this.filled});

  final bool filled;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: filled ? 16 : 14,
      height: filled ? 16 : 14,
      decoration: BoxDecoration(
        color: filled
            ? AppColors.secondaryContainer
            : AppColors.surfaceContainerHighest,
        shape: BoxShape.circle,
        boxShadow: filled
            ? const [
                BoxShadow(
                  color: Color(0x33FEB300),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: filled
          ? Center(
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.onSecondaryContainer.withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}

class _NumberKey extends StatelessWidget {
  const _NumberKey({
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
      color: AppColors.surfaceContainerHigh.withValues(alpha: 0.6),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onTap(digit),
        child: SizedBox(
          width: 64,
          height: 64,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$digit',
                style: const TextStyle(
                  fontSize: 20,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
              Text(
                letters ?? ' ',
                style: const TextStyle(
                  fontSize: 11,
                  height: 1.2,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w500,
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

class _IconKey extends StatelessWidget {
  const _IconKey({
    required this.icon,
    required this.iconSize,
    required this.color,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final double iconSize;
  final Color color;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerHigh.withValues(alpha: 0.6),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 64,
            height: 64,
            child: Icon(icon, size: iconSize, color: color),
          ),
        ),
      ),
    );
  }
}

class _UnlockFooter extends StatelessWidget {
  const _UnlockFooter({required this.onForgotPin});

  final VoidCallback onForgotPin;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Material(
            color: AppColors.surfaceContainerHigh.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(999),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onForgotPin,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Text(
                  'Forgot PIN?',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.14,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle, size: 15, color: AppColors.primary),
              SizedBox(width: 6),
              Text(
                'Biometric unlock enabled',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: 112,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.onSurface.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }
}
