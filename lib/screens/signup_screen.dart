import 'package:material_ui/material_ui.dart';

import '../screens/login_screen.dart';
import '../screens/notepad_screen.dart';
import '../theme/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/google_logo.dart';
import '../widgets/primary_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptedTerms = false;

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

  void _showComingSoon(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$label will be added soon')));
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
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _ProgressRow(),
              const SizedBox(height: 24),
              const _Heading(),
              const SizedBox(height: 16),
              _SignupForm(
                obscurePassword: _obscurePassword,
                obscureConfirmPassword: _obscureConfirmPassword,
                acceptedTerms: _acceptedTerms,
                onTogglePassword: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
                onToggleConfirmPassword: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
                onToggleTerms: () {
                  setState(() {
                    _acceptedTerms = !_acceptedTerms;
                  });
                },
                onTermsTap: () => _showComingSoon(context, 'Terms'),
                onPrivacyTap: () => _showComingSoon(context, 'Privacy Policy'),
                onSubmit: () => _openNotepad(context),
              ),
              const SizedBox(height: 24),
              const _Divider(),
              const SizedBox(height: 24),
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: () => _openNotepad(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.surfaceContainerLowest,
                    foregroundColor: AppColors.onSurface,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GoogleLogo(size: 20),
                      SizedBox(width: 12),
                      Text(
                        'Continue with Google',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.428571,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0D1A2E2B),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                        Icons.lightbulb_rounded,
                        size: 16,
                        color: AppColors.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your nest is ready',
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.375,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Sync unlimited checklists, voice memos, and rich text across all your mobile devices instantly.',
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
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account?',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.571429,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: () => _openLogin(context),
                    child: const Text(
                      'Log In',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.428571,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.14,
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: const [
            _ProgressSegment(width: 32, active: true),
            SizedBox(width: 6),
            _ProgressSegment(width: 32, active: true),
            SizedBox(width: 6),
            _ProgressSegment(width: 32, active: true),
            SizedBox(width: 6),
            _ProgressSegment(width: 10, active: false),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(999),
            boxShadow: const [
              BoxShadow(color: Color(0x0A0A1F1C), blurRadius: 4),
            ],
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.eco_rounded, size: 14, color: AppColors.secondary),
              SizedBox(width: 4),
              Text(
                'Safe & Private',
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

class _ProgressSegment extends StatelessWidget {
  const _ProgressSegment({required this.width, required this.active});

  final double width;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 6,
      decoration: BoxDecoration(
        color: active ? AppColors.primaryContainer : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.edit_note_rounded,
                size: 20,
                color: AppColors.secondary,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Join NoteNest',
              style: TextStyle(
                fontSize: 12,
                height: 1.333333,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'Create account',
          style: TextStyle(
            fontSize: 28,
            height: 1.285714,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.28,
            color: AppColors.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Start organizing your thoughts and checklists in your personal sanctuary.',
          style: TextStyle(
            fontSize: 14,
            height: 1.571429,
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _SignupForm extends StatelessWidget {
  const _SignupForm({
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.acceptedTerms,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
    required this.onToggleTerms,
    required this.onTermsTap,
    required this.onPrivacyTap,
    required this.onSubmit,
  });

  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final bool acceptedTerms;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;
  final VoidCallback onToggleTerms;
  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyTap;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _FieldLabel('Full name', trailing: 'Personalized greeting'),
        const SizedBox(height: 6),
        const _InputBox(
          icon: Icons.person_outline_rounded,
          hint: 'Alex Morgan',
          keyboardType: TextInputType.name,
        ),
        const SizedBox(height: 16),
        const _FieldLabel('Email address'),
        const SizedBox(height: 6),
        const _InputBox(
          icon: Icons.mail_outline_rounded,
          hint: 'alex.morgan@example.com',
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 16),
        const _FieldLabel(
          'Password',
          trailing: '8+ characters',
          trailingIcon: Icons.shield_outlined,
        ),
        const SizedBox(height: 6),
        _InputBox(
          icon: Icons.lock_outline_rounded,
          hint: 'Create a strong password',
          obscureText: obscurePassword,
          toggle: _PasswordToggle(
            obscure: obscurePassword,
            onTap: onTogglePassword,
          ),
        ),
        const SizedBox(height: 16),
        const _FieldLabel('Confirm password'),
        const SizedBox(height: 6),
        _InputBox(
          icon: Icons.verified_user_outlined,
          hint: 'Repeat your password',
          obscureText: obscureConfirmPassword,
          toggle: _PasswordToggle(
            obscure: obscureConfirmPassword,
            onTap: onToggleConfirmPassword,
          ),
        ),
        const SizedBox(height: 16),
        const _StrengthMeter(),
        const SizedBox(height: 12),
        _TermsRow(
          accepted: acceptedTerms,
          onToggle: onToggleTerms,
          onTermsTap: onTermsTap,
          onPrivacyTap: onPrivacyTap,
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: 'Create Account',
          icon: Icons.arrow_forward_rounded,
          backgroundColor: AppColors.primaryContainer,
          radius: 16,
          onPressed: onSubmit,
        ),
      ],
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label, {this.trailing, this.trailingIcon});

  final String label;
  final String? trailing;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            height: 1.333333,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.24,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        if (trailing != null)
          Row(
            children: [
              if (trailingIcon != null)
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Icon(trailingIcon, size: 13, color: AppColors.primary),
                ),
              Text(
                trailing!,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.272727,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.33,
                  color: trailingIcon == null
                      ? AppColors.outline
                      : AppColors.primary,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _InputBox extends StatelessWidget {
  const _InputBox({
    required this.icon,
    required this.hint,
    this.keyboardType,
    this.obscureText = false,
    this.toggle,
  });

  final IconData icon;
  final String hint;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? toggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 54),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Positioned(
            left: 16,
            child: Icon(icon, size: 20, color: AppColors.primaryContainer),
          ),
          TextField(
            keyboardType: keyboardType,
            obscureText: obscureText,
            style: const TextStyle(
              fontSize: 16,
              height: 1.625,
              color: AppColors.onSurface,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontSize: 16,
                height: 1.625,
                color: Color(0x99000000),
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.only(
                left: 48,
                right: toggle != null ? 48 : 16,
                top: 14,
                bottom: 14,
              ),
            ),
          ),
          if (toggle != null) Positioned(right: 14, child: toggle!),
        ],
      ),
    );
  }
}

class _PasswordToggle extends StatelessWidget {
  const _PasswordToggle({required this.obscure, required this.onTap});

  final bool obscure;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(
          obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          size: 20,
          color: AppColors.outline,
        ),
      ),
    );
  }
}

class _StrengthMeter extends StatelessWidget {
  const _StrengthMeter();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: _StrengthBar(active: true)),
        const SizedBox(width: 6),
        const Expanded(child: _StrengthBar(active: true)),
        const SizedBox(width: 6),
        const Expanded(child: _StrengthBar(active: false)),
        const SizedBox(width: 6),
        const Expanded(child: _StrengthBar(active: false)),
        const SizedBox(width: 4),
        const Text(
          'Good strength',
          style: TextStyle(
            fontSize: 11,
            height: 1.272727,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.33,
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _StrengthBar extends StatelessWidget {
  const _StrengthBar({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4,
      decoration: BoxDecoration(
        color: active ? AppColors.primaryContainer : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

class _TermsRow extends StatelessWidget {
  const _TermsRow({
    required this.accepted,
    required this.onToggle,
    required this.onTermsTap,
    required this.onPrivacyTap,
  });

  final bool accepted;
  final VoidCallback onToggle;
  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onToggle,
          child: Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(top: 2),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: accepted
                  ? AppColors.primaryContainer
                  : AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(6),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x140A1F1C),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Icon(
              Icons.check_rounded,
              size: 16,
              color: accepted ? AppColors.onPrimary : AppColors.transparent,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: onTermsTap,
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.357143,
                  color: AppColors.onSurfaceVariant,
                ),
                children: [
                  const TextSpan(text: "I agree to NoteNest's "),
                  const TextSpan(
                    text: 'Terms',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.333333,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const TextSpan(text: ' and '),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: GestureDetector(
                      onTap: onPrivacyTap,
                      child: const Text(
                        'Privacy Policy',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.333333,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(height: 1, color: AppColors.surfaceVariant),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          color: AppColors.surface,
          child: const Text(
            'or',
            style: TextStyle(
              fontSize: 12,
              height: 1.333333,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.24,
              color: AppColors.outline,
            ),
          ),
        ),
      ],
    );
  }
}
