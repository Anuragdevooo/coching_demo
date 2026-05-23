import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/domain/entities/user.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../auth/presentation/widgets/auth_backdrop.dart';
import '../widgets/profile_stat_card.dart';
import '../widgets/profile_tile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.user});

  final User user;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  bool _notifications = true;
  bool _biometrics = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _fade = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _confirmLogout() async {
    final theme = Theme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Sign out?'),
        content: Text(
          'You will need to sign in again to access your account.',
          style: theme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
              minimumSize: const Size(96, 44),
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final palette = theme.extension<AppPalette>()!;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark
          ? SystemUiOverlayStyle.light.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: AppColors.darkBackground,
            )
          : SystemUiOverlayStyle.dark.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: AppColors.lightBackground,
            ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            'Profile',
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout_rounded),
              tooltip: 'Sign out',
              onPressed: _confirmLogout,
            ),
            const SizedBox(width: 4),
          ],
        ),
        body: AuthBackdrop(
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: FadeTransition(
                    opacity: _fade,
                    child: SlideTransition(
                      position: _slide,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _ProfileHeader(user: widget.user),
                          const SizedBox(height: 20),
                          _AccountDetailsCard(user: widget.user),
                          const SizedBox(height: 20),
                          Row(
                            children: const [
                              Expanded(
                                child: ProfileStatCard(
                                  label: 'Balance',
                                  value: '\$12,480',
                                  icon: Icons.account_balance_wallet_outlined,
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: ProfileStatCard(
                                  label: 'Saved',
                                  value: '\$2,340',
                                  icon: Icons.savings_outlined,
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: ProfileStatCard(
                                  label: 'Cards',
                                  value: '3',
                                  icon: Icons.credit_card_outlined,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          _SectionLabel(label: 'Account', palette: palette),
                          const SizedBox(height: 8),
                          _Section(
                            children: [
                              ProfileTile(
                                icon: Icons.person_outline_rounded,
                                title: 'Personal information',
                                subtitle: 'Name, email, phone',
                                onTap: () {},
                              ),
                              ProfileTile(
                                icon: Icons.shield_outlined,
                                title: 'Security',
                                subtitle: 'Password & 2FA',
                                onTap: () {},
                              ),
                              ProfileTile(
                                icon: Icons.payments_outlined,
                                title: 'Payment methods',
                                subtitle: 'Cards and bank accounts',
                                onTap: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _SectionLabel(
                              label: 'Preferences', palette: palette),
                          const SizedBox(height: 8),
                          _Section(
                            children: [
                              ProfileTile(
                                icon: Icons.notifications_none_rounded,
                                title: 'Push notifications',
                                subtitle: 'Transactions and alerts',
                                trailing: Switch.adaptive(
                                  value: _notifications,
                                  onChanged: (v) =>
                                      setState(() => _notifications = v),
                                ),
                              ),
                              ProfileTile(
                                icon: Icons.fingerprint_rounded,
                                title: 'Biometric sign-in',
                                subtitle: 'Face ID / fingerprint',
                                trailing: Switch.adaptive(
                                  value: _biometrics,
                                  onChanged: (v) =>
                                      setState(() => _biometrics = v),
                                ),
                              ),
                              ProfileTile(
                                icon: Icons.dark_mode_outlined,
                                title: 'Appearance',
                                subtitle: 'Follows system',
                                onTap: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _SectionLabel(label: 'Support', palette: palette),
                          const SizedBox(height: 8),
                          _Section(
                            children: [
                              ProfileTile(
                                icon: Icons.help_outline_rounded,
                                title: 'Help center',
                                onTap: () {},
                              ),
                              ProfileTile(
                                icon: Icons.policy_outlined,
                                title: 'Privacy policy',
                                onTap: () {},
                              ),
                              ProfileTile(
                                icon: Icons.info_outline_rounded,
                                title: 'About',
                                subtitle: 'Version 1.0.0',
                                onTap: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          TextButton.icon(
                            onPressed: _confirmLogout,
                            icon: const Icon(Icons.logout_rounded),
                            label: const Text('Sign out'),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.error,
                              minimumSize: const Size.fromHeight(48),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    final initial = user.name.isNotEmpty ? user.name[0].toUpperCase() : '?';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.brandGradient,
              boxShadow: [
                BoxShadow(
                  color: AppColors.brandPrimary.withValues(alpha: 0.35),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Center(
              child: Text(
                initial,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name.isEmpty ? 'Coching member' : user.name,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user.email,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified_rounded,
                          color: AppColors.success, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'Verified',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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

class _AccountDetailsCard extends StatelessWidget {
  const _AccountDetailsCard({required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Account details',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          _DetailRow(
            icon: Icons.person_outline_rounded,
            label: 'Full name',
            value: user.name.isEmpty ? '—' : user.name,
          ),
          const SizedBox(height: 12),
          _DetailRow(
            icon: Icons.mail_outline_rounded,
            label: 'Email',
            value: user.email,
          ),
          const SizedBox(height: 12),
          _DetailRow(
            icon: Icons.badge_outlined,
            label: 'User ID',
            value: user.id,
            monospace: true,
          ),
          const SizedBox(height: 12),
          _DetailRow(
            icon: Icons.vpn_key_outlined,
            label: 'Session token',
            value: user.token,
            monospace: true,
            truncate: true,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.monospace = false,
    this.truncate = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool monospace;
  final bool truncate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: palette.textSecondary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: palette.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: truncate ? 1 : null,
                overflow: truncate ? TextOverflow.ellipsis : null,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontFeatures: monospace
                      ? const [FontFeature.tabularFigures()]
                      : null,
                  fontFamily: monospace ? 'monospace' : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label, required this.palette});

  final String label;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        label.toUpperCase(),
        style: theme.textTheme.labelSmall?.copyWith(
          color: palette.textSecondary,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;

    final separated = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      separated.add(children[i]);
      if (i != children.length - 1) {
        separated.add(Divider(height: 1, color: palette.border));
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: palette.border),
      ),
      child: Column(children: separated),
    );
  }
}
