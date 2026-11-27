import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.onBack,
    this.onSkip,
    this.showSkip = true,
    this.showAvatar = true,
  });

  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final bool showSkip;
  final bool showAvatar;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface.withValues(alpha: 0.85),
      padding: EdgeInsets.only(top: MediaQuery.viewPaddingOf(context).top),
      child: SizedBox(
        height: 64,
        child: Row(
          children: [
            SizedBox(
              width: 44,
              height: 44,
              child: IconButton(
                onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                icon: const Icon(
                  Icons.arrow_back,
                  size: 24,
                  color: AppColors.onSurface,
                ),
                tooltip: 'Go back',
              ),
            ),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                  color: AppColors.onSurface,
                ),
              ),
            ),
            if (showSkip || showAvatar)
              Row(
                children: [
                  if (showSkip)
                    SizedBox(
                      width: 56,
                      height: 44,
                      child: TextButton(
                        onPressed: onSkip,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          padding: EdgeInsets.zero,
                        ),
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  if (showAvatar)
                    Container(
                      width: 32,
                      height: 32,
                      margin: const EdgeInsets.only(left: 4, right: 16),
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
                ],
              ),
          ],
        ),
      ),
    );
  }
}
