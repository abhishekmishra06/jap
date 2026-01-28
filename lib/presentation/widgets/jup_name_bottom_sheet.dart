import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/haptic_utils.dart';
import '../../data/models/jup_name_model.dart';
import '../providers/audio_provider.dart';

class JupNameBottomSheet extends ConsumerStatefulWidget {
  final JupNameModel jupName;

  const JupNameBottomSheet({super.key, required this.jupName});

  @override
  ConsumerState<JupNameBottomSheet> createState() => _JupNameBottomSheetState();
}

class _JupNameBottomSheetState extends ConsumerState<JupNameBottomSheet> {
  bool _isSpeaking = false;
  bool _isPlayingMusic = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.5,
      decoration: BoxDecoration(
        gradient: theme.brightness == Brightness.dark
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.darkSurface, AppColors.darkCard],
              )
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.lightSurface, AppColors.lightCard],
              ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          // Handle Bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          const SizedBox(height: 24),

          // Name and Emoji
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: AppColors.cardGradient,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.accentPurple.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                widget.jupName.emoji,
                style: const TextStyle(fontSize: 50),
              ),
            ),
          ).animate(onPlay: (controller) => controller.repeat())
            .shimmer(duration: const Duration(seconds: 2)),

          const SizedBox(height: 16),

          Text(
            widget.jupName.name,
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ).animate()
            .fadeIn(duration: const Duration(milliseconds: 400))
            .slideY(begin: 0.2, end: 0),

          const SizedBox(height: 8),

          Text(
            '${widget.jupName.voiceType} • ${widget.jupName.musicVibe}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.brightness == Brightness.dark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ).animate()
            .fadeIn(delay: const Duration(milliseconds: 200), duration: const Duration(milliseconds: 400)),

          const SizedBox(height: 40),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  context,
                  icon: Icons.record_voice_over_rounded,
                  label: 'Speak',
                  color: AppColors.accentPink,
                  isActive: _isSpeaking,
                  onTap: _speakName,
                ),
                _buildActionButton(
                  context,
                  icon: Icons.music_note_rounded,
                  label: 'Play Music',
                  color: AppColors.accentBlue,
                  isActive: _isPlayingMusic,
                  onTap: _toggleMusic,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Music Wave Animation (when playing)
          if (_isPlayingMusic)
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(
                  20,
                  (index) => Container(
                    width: 3,
                    height: 20 + (index % 5) * 8.0,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: AppColors.accentBlue.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                    .scaleY(
                      duration: Duration(milliseconds: 400 + (index % 3) * 100),
                      begin: 0.3,
                      end: 1.0,
                    ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        HapticUtils.mediumImpact();
        onTap();
      },
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isActive
                    ? [color, color.withOpacity(0.7)]
                    : [color.withOpacity(0.2), color.withOpacity(0.1)],
              ),
              shape: BoxShape.circle,
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: color.withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ]
                  : [],
            ),
            child: Icon(
              icon,
              size: 32,
              color: Colors.white,
            ),
          ).animate(target: isActive ? 1 : 0)
            .scale(duration: const Duration(milliseconds: 200)),
          
          const SizedBox(height: 8),
          
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: isActive ? color : theme.textTheme.bodyMedium?.color,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _speakName() async {
    setState(() => _isSpeaking = true);
    
    try {
      final ttsService = ref.read(ttsServiceProvider);
      await ttsService.speakName(widget.jupName.name, widget.jupName.voiceType);
      
      // Auto stop after speaking
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() => _isSpeaking = false);
      }
    } catch (e) {
      print('Error speaking: $e');
      if (mounted) {
        setState(() => _isSpeaking = false);
      }
    }
  }

  Future<void> _toggleMusic() async {
    if (_isPlayingMusic) {
      // Stop music
      setState(() => _isPlayingMusic = false);
      final audioService = ref.read(audioServiceProvider);
      await audioService.stopMusic();
    } else {
      // Play music
      setState(() => _isPlayingMusic = true);
      final audioService = ref.read(audioServiceProvider);
      await audioService.playMusic(widget.jupName.musicVibe);
    }
  }

  @override
  void dispose() {
    // Stop any playing audio
    if (_isPlayingMusic) {
      ref.read(audioServiceProvider).stopMusic();
    }
    super.dispose();
  }
}
