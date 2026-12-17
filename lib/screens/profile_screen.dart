import 'package:flutter/material.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';
import 'package:mobilna_parfimerija/consts/app_constants.dart';
import 'package:mobilna_parfimerija/providers/theme_provider.dart';
import 'package:mobilna_parfimerija/providers/wishlist_provider.dart';
import 'package:mobilna_parfimerija/screens/wishlist_screen.dart';
import 'package:mobilna_parfimerija/widgets/subtitle_text.dart';
import 'package:mobilna_parfimerija/widgets/title_text.dart';
import 'package:provider/provider.dart';
import 'package:mobilna_parfimerija/screens/admin_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showContact(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => const SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitlesTextWidget(label: 'Kontakt i prodavnica', fontSize: 28),
              SizedBox(height: 16),
              _ContactRow(Icons.place_outlined, AppConstants.contactAddress),
              _ContactRow(Icons.schedule, AppConstants.contactHours),
              _ContactRow(Icons.phone_outlined, AppConstants.contactPhone),
              _ContactRow(Icons.mail_outline, AppConstants.contactEmail),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final wishCount = context.watch<WishlistProvider>().count;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: AppColors.babyBlue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person_outline,
                      size: 30, color: AppColors.ink),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitlesTextWidget(label: 'Dobrodošli, gost', fontSize: 26),
                      SizedBox(height: 4),
                      SubtitleTextWidget(
                        label: 'Prijava stiže u sledećoj verziji.',
                        fontSize: 14,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const TitlesTextWidget(label: 'Opšte', fontSize: 26),
          const SizedBox(height: 6),
          _Tile(
            icon: Icons.admin_panel_settings,
            text: 'Administratorski panel',
            onTap: () {
            Navigator.push(
            context,
            MaterialPageRoute(
            builder: (context) => const AdminScreen(),
      ),
    );
  },
),
          _Tile(
            icon: Icons.favorite_border,
            text: 'Lista želja ($wishCount)',
            onTap: () => Navigator.pushNamed(context, WishlistScreen.routeName),
          ),
          _Tile(
            icon: Icons.storefront_outlined,
            text: 'Kontakt i prodavnica',
            onTap: () => _showContact(context),
          ),
          _Tile(
            icon: Icons.info_outline,
            text: 'O aplikaciji',
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'Scent House',
              applicationVersion: '1.0.0',
              children: const [
                Text('Digitalna parfimerija: pregled, pretraga i kupovina parfema.'),
              ],
            ),
          ),
          const Divider(height: 32),
          const TitlesTextWidget(label: 'Podešavanja', fontSize: 26),
          SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 4),
            secondary: const Icon(Icons.dark_mode_outlined,
                color: AppColors.babyBlue),
            title: const SubtitleTextWidget(label: 'Tamni režim'),
            value: theme.isDark,
            onChanged: theme.setDark,
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.text, required this.onTap});
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      onTap: onTap,
      leading: Icon(icon, color: AppColors.babyBlue),
      title: SubtitleTextWidget(label: text),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow(this.icon, this.text);
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.babyBlue),
          const SizedBox(width: 12),
          Expanded(child: SubtitleTextWidget(label: text)),
        ],
      ),
    );
  }
}
