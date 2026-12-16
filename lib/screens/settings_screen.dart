import 'package:material_ui/material_ui.dart';

import '../screens/calendar_screen.dart';
import '../screens/edit_profile_screen.dart';

import 'package:provider/provider.dart';

import '../features/authentication/providers/auth_provider.dart';
import '../screens/notepad_screen.dart';
import '../screens/note_unlock_screen.dart';
import '../screens/reset_password_screen.dart';
import '../screens/search_screen.dart';
import '../screens/set_pin_screen.dart';
import '../theme/app_colors.dart';

const String _avatarSrc =
    'https://lh3.googleusercontent.com/aida-public/AB6AXuBuIB42ZJBDSquL1sGVITdRZgTHapjvO_mwXuDe_AL2pjJvBnfEXK0bfTvThZNO3aqaL8Pa2lYe1aMZXsyvIHmeB_E-q-xPq30dakt6Kbiys27IBw4hxMVrKA_6cAcwSuJbit3tM2NGxqUIzPnfuKTUYoRsJ8jvNbdN9ZQ1yX02tU2VQKRORIC2WCBzHs835bcsmLgAozda5ENOBZPG0Icd2iIivheLm4goo285k8Zs';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _themeIndex = 0;
  bool _listView = true;
  int _tintIndex = 0;
  bool _backupSync = true;

  static const _themeOptions = <(String, IconData)>[
    ('Light', Icons.light_mode),
    ('Dark', Icons.dark_mode),
    ('Auto', Icons.auto_mode),
  ];

  static const _tints = <(Color, String)>[
    (AppColors.noteYellow, 'Warm Lemon'),
    (AppColors.notePinkPastel, 'Blush Pink'),
    (AppColors.noteBluePastel, 'Sky Blue'),
    (AppColors.noteMintGreen, 'Sage Green'),
    (Color(0xFFE1BEE7), 'Soft Lavender'),
    (Color(0xFFFFE0B2), 'Apricot'),
  ];

  void _comingSoon(String label) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$label will be added soon')));
  }

  void _openEditProfile() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const EditProfileScreen()),
    );
  }

  void _openNotes() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => const NotepadScreen()),
    );
  }

  void _openCalendar() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const CalendarScreen()),
    );
  }

  void _openSearch() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (context) => const SearchScreen()));
  }

  void _openSetPin() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (context) => const SetPinScreen()));
  }

  void _openLockedNotes() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const NoteUnlockScreen()),
    );
  }

  void _openChangePassword() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => const ResetPasswordScreen(),
      ),
    );
  }

  Future<void> _logOut() async {
    final auth = context.read<AuthProvider>();
    final ok = await auth.signOut();
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.errorMessage ?? 'Please retry.')),
      );
    }
  }

  void _handleBottomNav(String label) {
    if (label == 'Settings') return;
    if (label == 'Notes') {
      _openNotes();
      return;
    }
    if (label == 'Calendar') {
      _openCalendar();
      return;
    }
    _comingSoon(label);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _SettingsHeader(
        onSearch: _openSearch,
        onAvatar: _openEditProfile,
      ),
      bottomNavigationBar: _SettingsBottomNav(onSelect: _handleBottomNav),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildProfileCard(),
              const SizedBox(height: 16),
              _buildPremiumBanner(),
              const SizedBox(height: 16),
              _buildAppearanceSection(),
              const SizedBox(height: 16),
              _buildDataSyncSection(),
              const SizedBox(height: 16),
              _buildSecuritySection(),
              const SizedBox(height: 16),
              _buildAccountSection(),
              const SizedBox(height: 16),
              _buildAboutSection(),
              const SizedBox(height: 16),
              const _SanctuaryFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        shape: BoxShape.circle,
                      ),
                      child: ClipOval(
                        child: Image.network(
                          _avatarSrc,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(
                                Icons.person,
                                size: 28,
                                color: AppColors.primary,
                              ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -4,
                      right: -4,
                      child: Container(
                        width: 20,
                        height: 20,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 12,
                          color: AppColors.onPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              context.watch<AuthProvider>().displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                height: 1.375,
                                fontWeight: FontWeight.w600,
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainer,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              'Free',
                              style: TextStyle(
                                fontSize: 11,
                                height: 1.27,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.33,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        context.watch<AuthProvider>().user?.email ??
                            'Guest account',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
          const SizedBox(width: 8),
          InkWell(
            onTap: _openEditProfile,
            borderRadius: BorderRadius.circular(999),
            child: Container(
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.edit, size: 16, color: AppColors.primary),
                  SizedBox(width: 6),
                  Text(
                    'Edit',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.24,
                      color: AppColors.primary,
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

  Widget _buildPremiumBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(color: AppColors.secondaryFixed),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -24,
            bottom: -24,
            child: Container(
              width: 128,
              height: 128,
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.secondaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.hotel_class,
                      size: 24,
                      color: AppColors.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Go Premium',
                              style: TextStyle(
                                fontSize: 18,
                                height: 1.33,
                                fontWeight: FontWeight.w600,
                                color: AppColors.onSecondaryFixed,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.secondary,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'PRO',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                  color: AppColors.onSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Unlock unlimited note locks, cloud backup & exclusive seasonal palettes.',
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.5,
                            color: AppColors.onSecondaryFixedVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(
                    Icons.verified,
                    size: 16,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Ad-free forever',
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.27,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.33,
                      color: AppColors.onSecondaryFixedVariant,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () => _comingSoon('Upgrade'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.onPrimary,
                        elevation: 2,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        shape: const StadiumBorder(),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Upgrade Now',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(Icons.arrow_forward, size: 18),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppearanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Appearance'),
        const SizedBox(height: 6),
        _SettingsCard(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Theme',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.375,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'Soft daylight',
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.27,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.33,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    children: [
                      for (var i = 0; i < _themeOptions.length; i++)
                        Expanded(
                          child: _SegmentButton(
                            label: _themeOptions[i].$1,
                            icon: _themeOptions[i].$2,
                            selected: _themeIndex == i,
                            onTap: () => setState(() => _themeIndex = i),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const _ThinDivider(),
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Default view',
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.375,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Choose your sanctuary layout',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.5,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _SegmentButton(
                        label: 'List',
                        icon: Icons.view_agenda,
                        selected: _listView,
                        compact: true,
                        onTap: () => setState(() => _listView = true),
                      ),
                      _SegmentButton(
                        label: 'Grid',
                        icon: Icons.grid_view,
                        selected: !_listView,
                        compact: true,
                        onTap: () => setState(() => _listView = false),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const _ThinDivider(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Default note tint',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.375,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _tints[_tintIndex].$2,
                      style: const TextStyle(
                        fontSize: 11,
                        height: 1.27,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.33,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                const Text(
                  'New notes automatically blossom with this tone.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: AppColors.onSurfaceVariant,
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
                          onTap: () => setState(() => _tintIndex = i),
                          child: Container(
                            width: 40,
                            height: 40,
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: _tintIndex == i
                                  ? Border.all(
                                      color: AppColors.primary,
                                      width: 2,
                                    )
                                  : null,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: _tints[i].$1,
                                shape: BoxShape.circle,
                              ),
                              child: _tintIndex == i
                                  ? const Icon(
                                      Icons.check,
                                      size: 18,
                                      color: AppColors.primary,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDataSyncSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Data & Sync'),
        const SizedBox(height: 6),
        _SettingsCard(
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.cloud_sync,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Backup & sync',
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.375,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                      SizedBox(height: 2),
                      Row(
                        children: [
                          _StatusDot(),
                          SizedBox(width: 4),
                          Text(
                            'Last synced 2 min ago',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.5,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: _backupSync,
                  onChanged: (value) => setState(() => _backupSync = value),
                  activeThumbColor: AppColors.surfaceContainerLowest,
                  activeTrackColor: AppColors.primary,
                  inactiveThumbColor: AppColors.surfaceContainerLowest,
                  inactiveTrackColor: AppColors.surfaceContainer,
                ),
              ],
            ),
            const _ThinDivider(),
            _SettingsRow(
              icon: Icons.cloud_download,
              title: 'Restore from backup',
              subtitle: 'Recover notes from drive or local file',
              onTap: () => _comingSoon('Restore'),
            ),
            const _ThinDivider(),
            _SettingsRow(
              icon: Icons.ios_share,
              title: 'Export notes',
              subtitle: 'PDF, TXT, or JSON format',
              onTap: () => _comingSoon('Export'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSecuritySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Privacy & Security'),
        const SizedBox(height: 6),
        _SettingsCard(
          children: [
            _SettingsRow(
              icon: Icons.push_pin,
              iconColor: AppColors.primary,
              title: 'App lock PIN',
              subtitle: 'Set a 4-digit PIN for private notes',
              onTap: _openSetPin,
            ),
            const _ThinDivider(),
            _SettingsRow(
              icon: Icons.lock,
              title: 'Locked notes',
              subtitle: 'Open notes protected by your PIN',
              onTap: _openLockedNotes,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAccountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('Account'),
        const SizedBox(height: 6),
        _SettingsCard(
          children: [
            _SettingsRow(
              icon: Icons.lock_reset,
              title: 'Change password',
              onTap: _openChangePassword,
            ),
            const _ThinDivider(),
            _SettingsRow(icon: Icons.logout, title: 'Log out', onTap: _logOut),
            const _ThinDivider(),
            _SettingsRow(
              icon: Icons.delete_forever,
              title: 'Delete account',
              subtitle: 'Permanent removal of all notes',
              destructive: true,
              onTap: () => _comingSoon('Delete account'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader('About'),
        const SizedBox(height: 6),
        _SettingsCard(
          children: [
            _SettingsRow(
              icon: Icons.star,
              iconColor: AppColors.secondary,
              title: 'Rate NoteNest',
              onTap: () => _comingSoon('Rate NoteNest'),
            ),
            const _ThinDivider(),
            _SettingsRow(
              icon: Icons.privacy_tip,
              title: 'Privacy Policy',
              onTap: () => _comingSoon('Privacy Policy'),
            ),
            const _ThinDivider(),
            _SettingsRow(
              icon: Icons.info,
              title: 'App Version',
              trailing: const Text(
                '1.0.0 (142)',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.24,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  BoxDecoration _cardDecoration({
    Color color = AppColors.surfaceContainerLowest,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D1A2E2B),
          blurRadius: 8,
          offset: Offset(0, 2),
        ),
      ],
    );
  }
}

class _SettingsHeader extends StatelessWidget implements PreferredSizeWidget {
  const _SettingsHeader({required this.onSearch, required this.onAvatar});

  final VoidCallback onSearch;
  final VoidCallback onAvatar;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface.withValues(alpha: 0.88),
      padding: EdgeInsets.only(top: MediaQuery.viewPaddingOf(context).top),
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Text(
                'Settings',
                style: TextStyle(
                  fontSize: 20,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                  color: AppColors.onSurface,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: onSearch,
                tooltip: 'Search',
                icon: const Icon(
                  Icons.search,
                  size: 22,
                  color: AppColors.onSurfaceVariant,
                ),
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

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.all(Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Color(0x0D1A2E2B),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          height: 1.33,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
          color: AppColors.tertiary,
        ),
      ),
    );
  }
}

class _ThinDivider extends StatelessWidget {
  const _ThinDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Divider(
        height: 1,
        thickness: 1,
        color: AppColors.surfaceContainer,
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.onPrimary : AppColors.onSurfaceVariant;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 12 : 8,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.transparent,
          borderRadius: BorderRadius.circular(999),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: Color(0x140A1F1C),
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                height: 1.33,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.24,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.destructive = false,
    this.iconColor,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool destructive;
  final Color? iconColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final titleColor = destructive ? AppColors.error : AppColors.onSurface;
    final subtitleColor = destructive
        ? AppColors.error.withValues(alpha: 0.8)
        : AppColors.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: destructive
                  ? AppColors.errorContainer.withValues(alpha: 0.4)
                  : AppColors.surfaceContainerLow,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 20,
              color: destructive
                  ? AppColors.error
                  : (iconColor ?? AppColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.375,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: subtitleColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (trailing != null)
            trailing!
          else
            Icon(
              Icons.chevron_right,
              size: 20,
              color: destructive ? AppColors.error : AppColors.onSurfaceVariant,
            ),
        ],
      ),
    );
  }
}

class _SanctuaryFooter extends StatelessWidget {
  const _SanctuaryFooter();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.spa, size: 18, color: AppColors.primary),
          ),
          const SizedBox(height: 4),
          const Text(
            'NoteNest · Crafted for calm mindful journaling',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              height: 1.27,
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

class _SettingsBottomNav extends StatelessWidget {
  const _SettingsBottomNav({required this.onSelect});

  final ValueChanged<String> onSelect;

  static const _items = <(String, IconData)>[
    ('Notes', Icons.description),
    ('Calendar', Icons.calendar_today),
    ('Settings', Icons.settings),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.92),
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
          height: 64,
          child: Row(
            children: [
              for (final item in _items)
                Expanded(
                  child: InkWell(
                    onTap: () => onSelect(item.$1),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: item.$1 == 'Settings'
                                ? AppColors.primaryFixed.withValues(alpha: 0.4)
                                : AppColors.transparent,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Icon(
                            item.$2,
                            size: 24,
                            color: item.$1 == 'Settings'
                                ? AppColors.primaryContainer
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.$1,
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.27,
                            fontWeight: item.$1 == 'Settings'
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: item.$1 == 'Settings'
                                ? AppColors.primaryContainer
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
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
