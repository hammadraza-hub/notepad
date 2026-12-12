import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'onboarding_screen.dart';

<<<<<<< HEAD
=======
const String _logoSrc =
    'https://lh3.googleusercontent.com/aida/ALJJyrBfc6B8htp3XOikmzaYf1l9ipN898jORGxV2H4r1aUI68vCkzmK15wD3eHVR0ryYgUu_Kbefs4arrI7SWS-lrChaqMwLi7YxoM25nigo6fPR-o3vbS_G6-_cptMi6_91DNccqgmHbByJjEU4Oei1hS4cjQeGz_p1ZNOzY7GhEWnjVCnutrjgnoGg4Pw5d56JznVmJ31KKvg6R0bFQ3O-HkO4LTilwIEiGqQPKM925Wjqg';

>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void _openOnboarding(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            const Positioned(
              top: -96,
              left: -80,
              child: _AmbientGlow(
                color: AppColors.primaryFixed,
                size: 320,
                opacity: 0.45,
              ),
            ),
            const Positioned(
              top: 260,
              right: -96,
              child: _AmbientGlow(
                color: AppColors.secondaryFixed,
                size: 288,
                opacity: 0.4,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Opacity(opacity: 0.7, child: _ReadyBadge()),
                  ),
                  const Spacer(),
                  Center(
                    child: _BrandSection(
                      onLogoTap: () => _openOnboarding(context),
                    ),
                  ),
                  const Spacer(),
                  const _LoadingStatus(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow({
    required this.color,
    required this.size,
    required this.opacity,
  });

  final Color color;
  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: opacity),
            color.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }
}

class _ReadyBadge extends StatelessWidget {
  const _ReadyBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: SizedBox(width: 8, height: 8),
          ),
          SizedBox(width: 6),
          Text(
            'Ready',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.33,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandSection extends StatelessWidget {
  const _BrandSection({required this.onLogoTap});

  final VoidCallback onLogoTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(onTap: onLogoTap, child: const _BrandLogo()),
        const SizedBox(height: 28),
        const Text(
          'NoteNest',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.68,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 10),
        const Opacity(
          opacity: 0.9,
          child: Text(
            'WRITE • REMEMBER • ORGANIZE',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.7,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: 24),
        const _CozyPill(),
      ],
    );
  }
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 128,
      height: 128,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryContainer.withValues(alpha: 0.2),
                    AppColors.secondaryContainer.withValues(alpha: 0.2),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    blurRadius: 24,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
<<<<<<< HEAD
                child: Image.asset(
                  'assets/notepad_logo.webp',
                  fit: BoxFit.contain,
=======
                child: Image.network(
                  _logoSrc,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.edit_note,
                    size: 64,
                    color: AppColors.primary,
                  ),
>>>>>>> f8c6563931d054f3d7ae41991bf94d9453dba8d8
                ),
              ),
            ),
          ),
          Positioned(
            right: -4,
            bottom: -4,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.secondary.withValues(alpha: 0.2),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Icon(
                Icons.edit_note,
                size: 16,
                color: AppColors.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CozyPill extends StatelessWidget {
  const _CozyPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withValues(alpha: 0.05),
            blurRadius: 6,
          ),
        ],
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.nature_people, size: 14, color: AppColors.primary),
          SizedBox(width: 8),
          Text(
            'Your cozy sanctuary for thoughts',
            style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _LoadingStatus extends StatelessWidget {
  const _LoadingStatus();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 36,
                height: 36,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  backgroundColor: AppColors.primaryContainer.withValues(
                    alpha: 0.2,
                  ),
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: SizedBox(width: 8, height: 8),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock, size: 12, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(
              'v1.0 • Secure Cloud Sync',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 0.33,
                color: AppColors.onSurfaceVariant.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
