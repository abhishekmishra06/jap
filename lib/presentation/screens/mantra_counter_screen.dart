import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/haptic_utils.dart';
import '../../data/models/jup_name_model.dart';
import '../providers/jup_names_provider.dart';
import '../providers/audio_provider.dart';
import '../providers/settings_provider.dart';

class MantraCounterScreen extends ConsumerStatefulWidget {
  final JupNameModel jupName;

  const MantraCounterScreen({super.key, required this.jupName});

  @override
  ConsumerState<MantraCounterScreen> createState() => _MantraCounterScreenState();
}

class _MantraCounterScreenState extends ConsumerState<MantraCounterScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _counterController;
  late AnimationController _textAnimationController;
  late Animation<double> _pulseAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;
  bool _isMusicPlaying = false;
  int _localCounter = 0;
  String? _currentSong;

  @override
  void initState() {
    super.initState();
    _localCounter = widget.jupName.counter;
    _currentSong = widget.jupName.selectedSong;
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _counterController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    
    _textAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeOut),
    );
    
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _counterController, curve: Curves.elasticOut),
    );
    
    _textOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _textAnimationController, curve: Curves.easeOut),
    );
    
    _textSlide = Tween<Offset>(begin: Offset.zero, end: const Offset(0, -2)).animate(
      CurvedAnimation(parent: _textAnimationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _counterController.dispose();
    _textAnimationController.dispose();
    // Stop music if playing
    if (_isMusicPlaying) {
      ref.read(audioServiceProvider).stopMusic();
    }
    super.dispose();
  }

  Future<void> _incrementCounter() async {
    // Haptic feedback
    await HapticUtils.mediumImpact();
    
    // Increment counter
    setState(() {
      _localCounter++;
    });
    
    // Trigger animations
    _pulseController.forward().then((_) => _pulseController.reverse());
    _counterController.forward().then((_) => _counterController.reset());
    _textAnimationController.forward(from: 0.0);
    
    // Speak the name
    final ttsService = ref.read(ttsServiceProvider);
    await ttsService.speakName(widget.jupName.name, widget.jupName.voiceType);
    
    // Update in database
    final updatedName = widget.jupName.copyWith(
      counter: _localCounter,
      updatedAt: DateTime.now(),
    );
    await ref.read(jupNamesProvider.notifier).updateJupName(updatedName);
  }

  Future<void> _toggleMusic() async {
    if (_isMusicPlaying) {
      await ref.read(audioServiceProvider).stopMusic();
      setState(() => _isMusicPlaying = false);
    } else {
      // Show song selection dialog
      await _showSongSelectionDialog();
    }
    await HapticUtils.lightImpact();
  }
  
  Future<void> _showSongSelectionDialog() async {
    final selectedSong = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Song'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: AppConstants.getSongNames().map((songName) {
            return ListTile(
              leading: Icon(
                Icons.music_note_rounded,
                color: _currentSong == songName ? AppColors.accentPurple : null,
              ),
              title: Text(
                songName,
                style: TextStyle(
                  fontWeight: _currentSong == songName ? FontWeight.bold : FontWeight.normal,
                  color: _currentSong == songName ? AppColors.accentPurple : null,
                ),
              ),
              trailing: _currentSong == songName
                  ? const Icon(Icons.check_circle, color: AppColors.accentPurple)
                  : null,
              onTap: () => Navigator.pop(context, songName),
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
    
    if (selectedSong != null) {
      setState(() {
        _currentSong = selectedSong;
        _isMusicPlaying = true;
      });
      
      // Save selection
      final updatedName = widget.jupName.copyWith(
        selectedSong: selectedSong,
        updatedAt: DateTime.now(),
      );
      await ref.read(jupNamesProvider.notifier).updateJupName(updatedName);
      
      // Play the selected song
      final songPath = AppConstants.availableSongs[selectedSong];
      if (songPath != null) {
        await ref.read(audioServiceProvider).playMusic(songPath);
      }
    }
  }

  Future<void> _resetCounter() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Counter?'),
        content: Text('This will reset ${widget.jupName.name}\'s counter to 0.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await HapticUtils.heavyImpact();
      setState(() => _localCounter = 0);
      final updatedName = widget.jupName.copyWith(
        counter: 0,
        updatedAt: DateTime.now(),
      );
      await ref.read(jupNamesProvider.notifier).updateJupName(updatedName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = ref.watch(settingsProvider);
    final progress = widget.jupName.targetCount != null
        ? (_localCounter / widget.jupName.targetCount!).clamp(0.0, 1.0)
        : 0.0;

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
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${widget.jupName.name} Jap',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    // Music Toggle
                    IconButton(
                      icon: Icon(
                        _isMusicPlaying ? Icons.music_note_rounded : Icons.music_off_rounded,
                        color: Colors.white,
                      ),
                      onPressed: _toggleMusic,
                    ),
                    // Reset Button
                    IconButton(
                      icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                      onPressed: _resetCounter,
                    ),
                  ],
                ),
              ).animate()
                .fadeIn(duration: const Duration(milliseconds: 400))
                .slideY(begin: -0.2, end: 0),

              // Main Counter Area
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    color: theme.scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Emoji
                      AnimatedBuilder(
                        animation: _pulseAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _pulseAnimation.value,
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                gradient: AppColors.cardGradient,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.accentPurple.withOpacity(0.3),
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.accentPurple.withOpacity(0.3),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  widget.jupName.emoji,
                                  style: const TextStyle(fontSize: 60),
                                ),
                              ),
                            ),
                          );
                        },
                      ).animate(onPlay: (controller) => controller.repeat())
                        .shimmer(duration: const Duration(seconds: 2)),

                      const SizedBox(height: 24),

                      // Name
                      Text(
                        widget.jupName.name,
                        style: theme.textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate()
                        .fadeIn(delay: const Duration(milliseconds: 200)),

                      const SizedBox(height: 40),

                      // Counter Display
                      AnimatedBuilder(
                        animation: _scaleAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _scaleAnimation.value,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.accentPurple.withOpacity(0.2),
                                    AppColors.accentPink.withOpacity(0.2),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppColors.accentPurple.withOpacity(0.3),
                                  width: 2,
                                ),
                              ),
                              child: Text(
                                _localCounter.toString(),
                                style: theme.textTheme.displayLarge?.copyWith(
                                  fontSize: 72,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.accentPurple,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      if (widget.jupName.targetCount != null) ...[
                        const SizedBox(height: 16),
                        Text(
                          'Target: ${widget.jupName.targetCount}',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.brightness == Brightness.dark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: AppColors.accentPurple.withOpacity(0.1),
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.accentPurple),
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${(_localCounter / widget.jupName.targetCount! * 100).toStringAsFixed(1)}% Complete',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],

                      const SizedBox(height: 60),

                      // Main Tap Button with Animated Text
                      SizedBox(
                        width: 200,
                        height: 200,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Main Button
                            GestureDetector(
                              onTap: _incrementCounter,
                              child: Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      AppColors.accentPurple,
                                      AppColors.accentPink,
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.accentPurple.withOpacity(0.5),
                                      blurRadius: 30,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.touch_app_rounded,
                                      size: 60,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'TAP',
                                      style: theme.textTheme.titleLarge?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                                .shimmer(duration: const Duration(seconds: 2))
                                .scale(
                                  duration: const Duration(seconds: 1),
                                  begin: const Offset(0.95, 0.95),
                                  end: const Offset(1.0, 1.0),
                                ),
                            ),
                            
                            // Animated Text Overlay
                            AnimatedBuilder(
                              animation: _textAnimationController,
                              builder: (context, child) {
                                return Opacity(
                                  opacity: _textOpacity.value,
                                  child: Transform.translate(
                                    offset: Offset(
                                      0,
                                      _textSlide.value.dy * 50,
                                    ),
                                    child: Text(
                                      widget.jupName.name,
                                      style: theme.textTheme.displayMedium?.copyWith(
                                        fontSize: 36,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: AppColors.accentPurple.withOpacity(0.8),
                                            blurRadius: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),

                      // Music Wave (if playing)
                      if (_isMusicPlaying)
                        SizedBox(
                          height: 40,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: List.generate(
                              15,
                              (index) => Container(
                                width: 4,
                                height: 15 + (index % 4) * 8.0,
                                margin: const EdgeInsets.symmetric(horizontal: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.accentPink.withOpacity(0.7),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                                .scaleY(
                                  duration: Duration(milliseconds: 400 + (index % 3) * 100),
                                  begin: 0.4,
                                  end: 1.0,
                                ),
                            ),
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
