import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/haptic_utils.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: theme.brightness == Brightness.dark
              ? AppColors.primaryGradient
              : AppColors.lightGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                      onPressed: () {
                        HapticUtils.lightImpact();
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Settings',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ).animate()
                .fadeIn(duration: const Duration(milliseconds: 400))
                .slideY(begin: -0.2, end: 0),

              // Settings Content
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    color: theme.scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.all(24),
                    children: [
                      // Appearance Section
                      _buildSectionHeader(theme, 'Appearance'),
                      const SizedBox(height: 12),
                      
                      _buildSettingTile(
                        context,
                        icon: Icons.dark_mode_rounded,
                        title: 'Dark Mode',
                        subtitle: settings.isDarkMode ? 'Enabled' : 'Disabled',
                        trailing: Switch(
                          value: settings.isDarkMode,
                          onChanged: (value) {
                            HapticUtils.lightImpact();
                            ref.read(settingsProvider.notifier).toggleDarkMode();
                          },
                          activeColor: AppColors.accentPurple,
                        ),
                      ).animate()
                        .fadeIn(delay: const Duration(milliseconds: 200), duration: const Duration(milliseconds: 400))
                        .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 24),

                      // Audio Section
                      _buildSectionHeader(theme, 'Audio'),
                      const SizedBox(height: 12),

                      _buildSettingTile(
                        context,
                        icon: Icons.music_note_rounded,
                        title: 'Startup Sound',
                        subtitle: 'Play a sound when app starts',
                        trailing: Switch(
                          value: settings.startupSoundEnabled,
                          onChanged: (value) {
                            HapticUtils.lightImpact();
                            ref.read(settingsProvider.notifier).toggleStartupSound();
                          },
                          activeColor: AppColors.accentPurple,
                        ),
                      ).animate()
                        .fadeIn(delay: const Duration(milliseconds: 300), duration: const Duration(milliseconds: 400))
                        .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 16),

                      _buildSettingTile(
                        context,
                        icon: Icons.volume_up_rounded,
                        title: 'Volume',
                        subtitle: '${(settings.volumeLevel * 100).toInt()}%',
                        trailing: SizedBox(
                          width: 150,
                          child: Slider(
                            value: settings.volumeLevel,
                            onChanged: (value) {
                              ref.read(settingsProvider.notifier).setVolume(value);
                            },
                            activeColor: AppColors.accentPurple,
                            inactiveColor: AppColors.accentPurple.withOpacity(0.3),
                          ),
                        ),
                      ).animate()
                        .fadeIn(delay: const Duration(milliseconds: 400), duration: const Duration(milliseconds: 400))
                        .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 24),

                      // Behavior Section
                      _buildSectionHeader(theme, 'Behavior'),
                      const SizedBox(height: 12),

                      _buildSettingTile(
                        context,
                        icon: Icons.touch_app_rounded,
                        title: 'Default Action',
                        subtitle: settings.defaultAction == AppConstants.actionSpeak
                            ? 'Speak name'
                            : 'Play music',
                        trailing: DropdownButton<String>(
                          value: settings.defaultAction,
                          underline: const SizedBox(),
                          items: const [
                            DropdownMenuItem(
                              value: 'speak',
                              child: Text('Speak'),
                            ),
                            DropdownMenuItem(
                              value: 'music',
                              child: Text('Music'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              HapticUtils.lightImpact();
                              ref.read(settingsProvider.notifier).setDefaultAction(value);
                            }
                          },
                        ),
                      ).animate()
                        .fadeIn(delay: const Duration(milliseconds: 500), duration: const Duration(milliseconds: 400))
                        .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 16),

                      _buildSettingTile(
                        context,
                        icon: Icons.record_voice_over_rounded,
                        title: 'Voice Only Mode',
                        subtitle: 'Disable music playback',
                        trailing: Switch(
                          value: settings.voiceOnlyMode,
                          onChanged: (value) {
                            HapticUtils.lightImpact();
                            ref.read(settingsProvider.notifier).toggleVoiceOnlyMode();
                          },
                          activeColor: AppColors.accentPurple,
                        ),
                      ).animate()
                        .fadeIn(delay: const Duration(milliseconds: 600), duration: const Duration(milliseconds: 400))
                        .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 24),

                      // About Section
                      _buildSectionHeader(theme, 'About'),
                      const SizedBox(height: 12),

                      _buildSettingTile(
                        context,
                        icon: Icons.info_rounded,
                        title: 'App Version',
                        subtitle: '1.0.0',
                        trailing: const SizedBox(),
                      ).animate()
                        .fadeIn(delay: const Duration(milliseconds: 700), duration: const Duration(milliseconds: 400))
                        .slideX(begin: -0.2, end: 0),

                      const SizedBox(height: 16),

                      _buildSettingTile(
                        context,
                        icon: Icons.favorite_rounded,
                        title: 'Made with love',
                        subtitle: 'For Gen-Z sound lovers 💜',
                        trailing: const SizedBox(),
                      ).animate()
                        .fadeIn(delay: const Duration(milliseconds: 800), duration: const Duration(milliseconds: 400))
                        .slideX(begin: -0.2, end: 0),
                    ],
                  ),
                ).animate()
                  .fadeIn(delay: const Duration(milliseconds: 200), duration: const Duration(milliseconds: 400))
                  .slideY(begin: 0.2, end: 0),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.accentPurple,
      ),
    );
  }

  Widget _buildSettingTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.accentPurple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: AppColors.accentPurple,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.brightness == Brightness.dark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
