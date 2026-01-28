import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/haptic_utils.dart';
import '../providers/jup_names_provider.dart';
import '../widgets/glassmorphism_card.dart';
import '../widgets/jup_name_bottom_sheet.dart';
import 'mantra_counter_screen.dart';
import 'add_edit_name_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  String _getRandomGreeting() {
    final random = Random();
    return AppConstants.greetings[random.nextInt(AppConstants.greetings.length)];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jupNames = ref.watch(jupNamesProvider);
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with Settings
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Jup',
                          style: theme.textTheme.displayMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Your Sound Companion',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.settings_rounded, color: Colors.white),
                      iconSize: 28,
                      onPressed: () {
                        HapticUtils.lightImpact();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SettingsScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ).animate()
                .fadeIn(duration: const Duration(milliseconds: 600))
                .slideY(begin: -0.2, end: 0),

              const SizedBox(height: 20),

              // Greeting
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  _getRandomGreeting(),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ).animate()
                .fadeIn(delay: const Duration(milliseconds: 200), duration: const Duration(milliseconds: 600))
                .slideX(begin: -0.2, end: 0),

              const SizedBox(height: 24),

              // Jup Names List
              Expanded(
                child: jupNames.isEmpty
                    ? _buildEmptyState(context, theme)
                    : _buildNamesList(context, jupNames),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          HapticUtils.mediumImpact();
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddEditNameScreen()),
          );
        },
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Name'),
        backgroundColor: AppColors.accentPurple,
      ).animate()
        .fadeIn(delay: const Duration(milliseconds: 800), duration: const Duration(milliseconds: 600))
        .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.0, 1.0)),
    );
  }

  Widget _buildEmptyState(BuildContext context, ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.music_note_rounded,
            size: 80,
            color: Colors.white.withOpacity(0.3),
          ).animate(onPlay: (controller) => controller.repeat())
            .shimmer(duration: const Duration(seconds: 2)),
          
          const SizedBox(height: 24),
          
          Text(
            'No Jup Names Yet',
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          const SizedBox(height: 8),
          
          Text(
            'Tap the + button to add your first name',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withOpacity(0.7),
            ),
          ),
        ],
      ).animate()
        .fadeIn(duration: const Duration(milliseconds: 800))
        .scale(begin: const Offset(0.9, 0.9)),
    );
  }

  Widget _buildNamesList(BuildContext context, List jupNames) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: jupNames.length,
      itemBuilder: (context, index) {
        final jupName = jupNames[index];
        final delay = index * AppConstants.cardAnimationDelay;
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: GestureDetector(
            onTap: () {
              HapticUtils.lightImpact();
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => JupNameBottomSheet(jupName: jupName),
              );
            },
            child: GlassMorphismCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Emoji Circle
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            jupName.emoji,
                            style: const TextStyle(fontSize: 30),
                          ),
                        ),
                      ),
                      
                      const SizedBox(width: 16),
                      
                      // Name and Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              jupName.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${jupName.voiceType} • ${jupName.musicVibe}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Action Icons
                      Row(
                        children: [
                          _buildActionIcon(Icons.record_voice_over_rounded, AppColors.accentPink),
                          const SizedBox(width: 8),
                          _buildActionIcon(Icons.music_note_rounded, AppColors.accentBlue),
                          if (jupName.hasReminder) ...[
                            const SizedBox(width: 8),
                            _buildActionIcon(Icons.notifications_active_rounded, AppColors.accentYellow),
                          ],
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Counter Display
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.accentPurple.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.repeat_rounded,
                              size: 18,
                              color: AppColors.accentPurple,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Count: ${jupName.counter}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        if (jupName.targetCount != null)
                          Text(
                            '/ ${jupName.targetCount}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.7),
                            ),
                          ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // Start Jap Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        HapticUtils.mediumImpact();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MantraCounterScreen(jupName: jupName),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accentPurple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.play_circle_rounded, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Start Jap',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ).animate()
            .fadeIn(delay: Duration(milliseconds: delay), duration: const Duration(milliseconds: 600))
            .slideX(begin: 0.2, end: 0),
        );
      },
    );
  }

  Widget _buildActionIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 18,
        color: Colors.white,
      ),
    );
  }
}
