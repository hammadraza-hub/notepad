import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../features/authentication/providers/auth_provider.dart';
import '../features/authentication/auth_validation.dart';

import '../screens/login_screen.dart';
import '../screens/notepad_screen.dart';
import '../theme/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/primary_button.dart';
import '../widgets/reset_illustration.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _sending = false;
  bool _showSuccess = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _openNotepad(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => const NotepadScreen()),
    );
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => const LoginScreen()),
    );
  }

  void _showHelp(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Support will be added soon')));
  }

  Future<void> _submit() async {
    if (_sending) return;
    setState(() {
      _error = validateEmail(_emailController.text);
      _showSuccess = false;
    });
    if (_error != null) return;
    final auth = context.read<AuthProvider>();
    setState(() {
      _sending = true;
      _showSuccess = false;
    });
    final success = await auth.resetPassword(_emailController.text);
    if (!mounted) return;
    setState(() {
      _sending = false;
      _showSuccess = success;
      _error = success ? null : auth.errorMessage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: 'Onboarding Step 3',
        onBack: () => Navigator.of(context).maybePop(),
        onSkip: () => _openNotepad(context),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _StepperRow(),
              const SizedBox(height: 24),
              const _HeroCard(),
              const SizedBox(height: 24),
              const Text(
                'Reset password',
                style: TextStyle(
                  fontSize: 28,
                  height: 1.285714,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.28,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Lost your key to NoteNest? No worries. Enter your email and we’ll fly a secure reset link right to your inbox.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              const _FieldLabel('Email address', trailing: 'Work or Personal'),
              const SizedBox(height: 6),
              _EmailField(controller: _emailController),
              const SizedBox(height: 16),
              const _SpamHint(),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    _error!,
                    style: const TextStyle(color: AppColors.error),
                  ),
                ),
              if (_showSuccess) ...[
                const SizedBox(height: 16),
                const _SuccessBanner(),
              ],
              const SizedBox(height: 4),
              PrimaryButton(
                label: _sending ? 'Sending link...' : 'Send Reset Link',
                icon: _sending
                    ? Icons.hourglass_empty_rounded
                    : Icons.send_rounded,
                radius: 16,
                onPressed: _sending ? null : _submit,
              ),
              const SizedBox(height: 32),
              Column(
                children: [
                  GestureDetector(
                    onTap: () => _openLogin(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.arrow_back_rounded,
                            size: 18,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Back to Log In',
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.428571,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.14,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: AppColors.outlineVariant,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => _showHelp(context),
                        child: const Text(
                          "Can't access your email address? Get help",
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.5,
                            color: AppColors.outline,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: AppColors.outlineVariant,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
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

class _StepperRow extends StatelessWidget {
  const _StepperRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: 8,
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: 8,
              height: 6,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            borderRadius: BorderRadius.circular(999),
            boxShadow: const [
              BoxShadow(color: Color(0x0A0A1F1C), blurRadius: 4),
            ],
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: 14,
                color: AppColors.secondary,
              ),
              SizedBox(width: 4),
              Text(
                'Encrypted & Safe',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.272727,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.33,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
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
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            const _PastelAccents(),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 112,
                  height: 112,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.secondaryContainer.withValues(
                            alpha: 0.2,
                          ),
                        ),
                      ),
                      const ResetIllustration(),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest.withValues(
                      alpha: 0.9,
                    ),
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: const [
                      BoxShadow(color: Color(0x0A0A1F1C), blurRadius: 4),
                    ],
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 8,
                        height: 8,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.secondaryContainer,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Quick Nest Recovery',
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.272727,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.33,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PastelAccents extends StatelessWidget {
  const _PastelAccents();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 112,
      height: 112,
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              top: -12,
              left: -12,
              child: Transform.rotate(
                angle: -12 * 3.141592653589793 / 180,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.noteBluePastel.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 16,
              right: -16,
              child: Transform.rotate(
                angle: 15 * 3.141592653589793 / 180,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.noteYellow.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -16,
              right: 40,
              child: Transform.rotate(
                angle: -8 * 3.141592653589793 / 180,
                child: Container(
                  width: 64,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.noteMintGreen.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 12,
              left: 24,
              child: Transform.rotate(
                angle: 10 * 3.141592653589793 / 180,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.notePinkPastel.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label, {this.trailing});

  final String label;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            height: 1.428571,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.14,
            color: AppColors.onSurface,
          ),
        ),
        if (trailing != null)
          Text(
            trailing!,
            style: const TextStyle(
              fontSize: 11,
              height: 1.272727,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.33,
              color: AppColors.tertiary,
            ),
          ),
      ],
    );
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final hasText = controller.text.trim().isNotEmpty;
    return Container(
      constraints: const BoxConstraints(minHeight: 54),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140A1F1C),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          const Positioned(
            left: 14,
            child: Icon(
              Icons.mail_outline_rounded,
              size: 22,
              color: AppColors.tertiary,
            ),
          ),
          TextField(
            controller: controller,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(
              fontSize: 16,
              height: 1.625,
              color: AppColors.onSurface,
            ),
            decoration: const InputDecoration(
              hintText: 'alex.morgan@example.com',
              hintStyle: TextStyle(
                fontSize: 16,
                height: 1.625,
                color: Color(0xB26E7A76),
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.only(
                left: 44,
                right: 40,
                top: 14,
                bottom: 14,
              ),
            ),
          ),
          if (hasText)
            Positioned(
              right: 12,
              child: SizedBox(
                width: 32,
                height: 32,
                child: IconButton(
                  onPressed: () {
                    controller.clear();
                    FocusScope.of(context).unfocus();
                  },
                  icon: const Icon(
                    Icons.cancel_outlined,
                    size: 20,
                    color: AppColors.outline,
                  ),
                  tooltip: 'Clear input',
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SpamHint extends StatelessWidget {
  const _SpamHint();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(
              Icons.mark_email_read_rounded,
              size: 20,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Spam folder check',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.333333,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "If you don't spot our dove within two minutes, kindly peek into your spam or promotions tab.",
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
}

class _SuccessBanner extends StatelessWidget {
  const _SuccessBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.tertiaryFixed,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            size: 22,
            color: AppColors.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Link on its way!',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.333333,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onTertiaryFixed,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Check your inbox to finish resetting your NoteNest passcode.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: AppColors.onTertiaryFixed,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
