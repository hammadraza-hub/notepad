import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../features/authentication/providers/auth_provider.dart';
import '../features/authentication/auth_validation.dart';

import '../theme/app_colors.dart';
import '../widgets/app_header.dart';
import '../features/authentication/screens/account_status.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _bioController = TextEditingController();
  final bool _cloudSync = false;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    final auth = context.read<AuthProvider>();
    _nameController.text = auth.user?.displayName ?? '';
    _emailController.text = auth.user?.email ?? '';
    _bioController.text = auth.profile?.bio ?? '';
    _loaded = auth.profile != null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.inverseSurface,
          elevation: 8,
          duration: const Duration(milliseconds: 2400),
          margin: const EdgeInsets.fromLTRB(32, 0, 32, 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          content: Row(
            children: [
              const Icon(
                Icons.task_alt,
                size: 20,
                color: AppColors.primaryFixed,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inverseOnSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }

  Future<void> _saveChanges() async {
    if (_nameController.text.trim().isEmpty ||
        _nameController.text.trim().length > 100 ||
        _bioController.text.trim().length > 1000) {
      _showToast(
        'Use a name of 1–100 characters and a bio up to 1000 characters.',
      );
      return;
    }
    final auth = context.read<AuthProvider>();
    final ok = await auth.saveProfile(
      displayName: _nameController.text,
      bio: _bioController.text,
    );
    if (mounted) {
      _showToast(ok ? 'Profile saved.' : auth.errorMessage ?? 'Please retry.');
    }
  }

  Future<void> _confirmDelete() async {
    final auth = context.read<AuthProvider>();
    if (auth.isBusy) return;
    final password = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete NoteNest account?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Your account, profile and cloud data will be permanently deleted.',
            ),
            if (!auth.isGuest)
              TextField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Current password',
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    final value = password.text;
    // Dispose after the dialog route has finished its exit transition.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    password.dispose();
    if (confirmed != true || !mounted) return;
    final ok = await auth.deleteAccount(value);
    if (!ok && mounted) {
      _showToast(auth.errorMessage ?? 'Deletion failed. Please retry.');
    }
  }

  Future<void> _changeEmail() async {
    final auth = context.read<AuthProvider>();
    final email = TextEditingController();
    final password = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change email'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'New email'),
            ),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Current password'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Send verification'),
          ),
        ],
      ),
    );
    final address = email.text;
    final secret = password.text;
    await Future<void>.delayed(const Duration(milliseconds: 300));
    email.dispose();
    password.dispose();
    if (confirmed != true || !mounted) return;
    final error = validateEmail(address);
    if (error != null) {
      _showToast(error);
      return;
    }
    final ok = await auth.changeEmail(address, secret);
    if (mounted) {
      _showToast(
        ok
            ? 'Check your new email to confirm the change.'
            : auth.errorMessage ?? 'Please retry.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: 'Edit Profile',
        showSkip: false,
        showAvatar: false,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _ProfilePhotoSection(),
              const AccountStatus(),
              if (auth.isBusy) const LinearProgressIndicator(),
              const SizedBox(height: 24),
              _FieldCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _FieldLabel('Full Name'),
                    const SizedBox(height: 6),
                    _InputRow(
                      icon: Icons.person,
                      trailing: GestureDetector(
                        onTap: () {
                          _nameController.clear();
                          setState(() {});
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.cancel,
                            size: 18,
                            color: AppColors.outline,
                          ),
                        ),
                      ),
                      child: TextField(
                        controller: _nameController,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.625,
                          color: AppColors.onSurface,
                        ),
                        decoration: const InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: 'Your full name',
                          hintStyle: TextStyle(
                            fontSize: 16,
                            height: 1.625,
                            color: AppColors.outline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _FieldCard(
                background: AppColors.surfaceContainer,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Expanded(child: _FieldLabel('Email Address')),
                        const Icon(
                          Icons.lock,
                          size: 16,
                          color: AppColors.outline,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    _InputRow(
                      icon: Icons.mail,
                      iconColor: AppColors.outline,
                      child: TextField(
                        controller: _emailController,
                        readOnly: true,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.625,
                          color: AppColors.onSurfaceVariant,
                        ),
                        decoration: const InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.info_outline,
                          size: 14,
                          color: AppColors.outline,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            auth.isGuest
                                ? 'Create an account to add an email address.'
                                : 'Verify a new email address before it replaces this one.',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.5,
                              color: AppColors.outline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (auth.isRegistered)
                TextButton(
                  onPressed: auth.isBusy ? null : _changeEmail,
                  child: const Text('Change email'),
                ),
              const SizedBox(height: 20),
              _FieldCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: _FieldLabel('Personal Nest Sanctuary Bio'),
                        ),
                        Text(
                          'Optional',
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.27,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.33,
                            color: AppColors.outline,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.edit_note,
                            size: 22,
                            color: AppColors.outline,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _bioController,
                            minLines: 3,
                            maxLines: 5,
                            keyboardType: TextInputType.multiline,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.625,
                              color: AppColors.onSurface,
                            ),
                            decoration: const InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                              hintText: 'Capturing fleeting thoughts, botanical gardens, and slow living notes...',
                              hintStyle: TextStyle(
                                fontSize: 14,
                                height: 1.625,
                                color: AppColors.outline,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _CloudVaultCard(
                value: _cloudSync,
                onChanged: (_) => _showToast(
                  'Cloud backup will be connected in the backup module.',
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: auth.isBusy || auth.isProfileSyncPending
                      ? null
                      : _saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: AppColors.onPrimary,
                    elevation: 2,
                    shadowColor: AppColors.onSurface.withValues(alpha: 0.12),
                    shape: const StadiumBorder(),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Save Changes',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const _SectionDivider(),
              const SizedBox(height: 16),
              _DangerCard(onDelete: _confirmDelete),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfilePhotoSection extends StatelessWidget {
  const _ProfilePhotoSection();
  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Column(
      children: [
        const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
        const SizedBox(height: 12),
        Text(
          auth.displayName,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        Text(
          auth.isGuest
              ? 'Guest account'
              : auth.user!.emailVerified
              ? 'Email verified'
              : 'Email verification pending',
        ),
      ],
    );
  }
}

class _FieldCard extends StatelessWidget {
  const _FieldCard({
    required this.child,
    this.background = AppColors.surfaceContainerLowest,
  });

  final Widget child;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 11,
        height: 1.27,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.33,
        color: AppColors.onSurfaceVariant,
      ),
    );
  }
}

class _InputRow extends StatelessWidget {
  const _InputRow({
    required this.icon,
    required this.child,
    this.iconColor = AppColors.outline,
    this.trailing,
  });

  final IconData icon;
  final Widget child;
  final Color iconColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 22, color: iconColor),
        const SizedBox(width: 12),
        Expanded(child: child),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!],
      ],
    );
  }
}

class _CloudVaultCard extends StatelessWidget {
  const _CloudVaultCard({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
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
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.cloud_sync,
              size: 20,
              color: AppColors.onSecondaryContainer,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Automatic Cloud Vault',
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.375,
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurface,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Last synced today at 09:42 AM',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.surfaceContainerLowest,
            activeTrackColor: AppColors.primaryContainer,
            inactiveThumbColor: AppColors.surfaceContainerLowest,
            inactiveTrackColor: AppColors.surfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            height: 2,
            thickness: 2,
            color: AppColors.surfaceVariant,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'ACCOUNT SAFETY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
              color: AppColors.outline,
            ),
          ),
        ),
        const Expanded(
          child: Divider(
            height: 2,
            thickness: 2,
            color: AppColors.surfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _DangerCard extends StatelessWidget {
  const _DangerCard({required this.onDelete});

  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.errorContainer.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.errorContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  size: 20,
                  color: AppColors.error,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Permanent Account Deletion',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.375,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Deleting your account is irreversible. All synced notebooks, voice memos, locked diaries, and backups will be immediately wiped from your personal sanctuary.',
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
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onDelete,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.surfaceContainerLowest,
                foregroundColor: AppColors.error,
                elevation: 1,
                shape: const StadiumBorder(),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.delete_forever, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Delete NoteNest Account',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
