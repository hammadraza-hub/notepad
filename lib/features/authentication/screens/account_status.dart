import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';

class AccountStatus extends StatelessWidget {
  const AccountStatus({super.key});

  Future<void> _action(
    BuildContext context,
    Future<bool> Function() action,
    String message,
  ) async {
    final auth = context.read<AuthProvider>();
    final ok = await action();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? (auth.notice ?? message) : (auth.errorMessage ?? 'Try again.'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final needsVerification =
        auth.isRegistered && !(auth.user?.emailVerified ?? false);
    if (!needsVerification &&
        !auth.isProfileSyncPending &&
        auth.notice == null) {
      return const SizedBox.shrink();
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (auth.notice != null) Text(auth.notice!),
            if (auth.isProfileSyncPending)
              TextButton(
                onPressed: auth.isBusy
                    ? null
                    : () => _action(
                        context,
                        auth.retryProfileSync,
                        'Profile synced.',
                      ),
                child: const Text('Retry profile sync'),
              ),
            if (needsVerification) ...[
              Text('Verify your email address ${auth.user!.email ?? ''}.'),
              Wrap(
                children: [
                  TextButton(
                    onPressed: auth.isBusy
                        ? null
                        : () => _action(
                            context,
                            auth.sendVerificationEmail,
                            'Verification email sent.',
                          ),
                    child: const Text('Send verification email'),
                  ),
                  TextButton(
                    onPressed: auth.isBusy
                        ? null
                        : () => _action(
                            context,
                            auth.refreshUser,
                            'Verification status refreshed.',
                          ),
                    child: const Text('I have verified my email'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
