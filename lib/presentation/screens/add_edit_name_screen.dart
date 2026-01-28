import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/haptic_utils.dart';
import '../../data/models/jup_name_model.dart';
import '../providers/jup_names_provider.dart';

class AddEditNameScreen extends ConsumerStatefulWidget {
  final JupNameModel? jupName;

  const AddEditNameScreen({super.key, this.jupName});

  @override
  ConsumerState<AddEditNameScreen> createState() => _AddEditNameScreenState();
}

class _AddEditNameScreenState extends ConsumerState<AddEditNameScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  
  String _selectedEmoji = '';
  String _selectedVoiceType = AppConstants.voiceTypes[0];
  String _selectedMusicVibe = AppConstants.musicVibes[0];
  bool _hasReminder = false;
  TimeOfDay? _reminderTime;
  bool _hasTarget = false;
  final _targetCountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    
    if (widget.jupName != null) {
      // Edit mode
      _nameController.text = widget.jupName!.name;
      _selectedEmoji = widget.jupName!.emoji;
      _selectedVoiceType = widget.jupName!.voiceType;
      _selectedMusicVibe = widget.jupName!.musicVibe;
      _hasReminder = widget.jupName!.hasReminder;
      _hasTarget = widget.jupName!.targetCount != null;
      if (_hasTarget) {
        _targetCountController.text = widget.jupName!.targetCount.toString();
      }
      
      if (widget.jupName!.reminderTime != null) {
        final parts = widget.jupName!.reminderTime!.split(':');
        _reminderTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      }
    } else {
      // Add mode - select random emoji
      final random = Random();
      _selectedEmoji = AppConstants.nameEmojis[random.nextInt(AppConstants.nameEmojis.length)];
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetCountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEditMode = widget.jupName != null;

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
                      isEditMode ? 'Edit Name' : 'Add New Name',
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

              // Form
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    color: theme.scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      padding: const EdgeInsets.all(24),
                      children: [
                        // Emoji Selector
                        Center(
                          child: GestureDetector(
                            onTap: () => _showEmojiPicker(),
                            child: Container(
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
                                  _selectedEmoji,
                                  style: const TextStyle(fontSize: 50),
                                ),
                              ),
                            ),
                          ),
                        ).animate()
                          .fadeIn(delay: const Duration(milliseconds: 200), duration: const Duration(milliseconds: 400))
                          .scale(),

                        const SizedBox(height: 8),

                        Center(
                          child: TextButton.icon(
                            onPressed: _showEmojiPicker,
                            icon: const Icon(Icons.edit_rounded, size: 16),
                            label: const Text('Change Emoji'),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Name Input
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Name',
                            hintText: 'Enter a name (e.g., Radha)',
                            prefixIcon: Icon(Icons.person_rounded),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a name';
                            }
                            return null;
                          },
                        ).animate()
                          .fadeIn(delay: const Duration(milliseconds: 300), duration: const Duration(milliseconds: 400))
                          .slideX(begin: -0.2, end: 0),

                        const SizedBox(height: 24),

                        // Voice Type Selector
                        Text('Voice Type', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: AppConstants.voiceTypes.map((type) {
                            return _buildChoiceChip(type, _selectedVoiceType, (selected) {
                              setState(() => _selectedVoiceType = selected);
                            });
                          }).toList(),
                        ).animate()
                          .fadeIn(delay: const Duration(milliseconds: 400), duration: const Duration(milliseconds: 400)),

                        const SizedBox(height: 24),

                        // Music Vibe Selector
                        Text('Music Vibe', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: AppConstants.musicVibes.map((vibe) {
                            return _buildChoiceChip(vibe, _selectedMusicVibe, (selected) {
                              setState(() => _selectedMusicVibe = selected);
                            });
                          }).toList(),
                        ).animate()
                          .fadeIn(delay: const Duration(milliseconds: 500), duration: const Duration(milliseconds: 400)),

                        const SizedBox(height: 24),

                        // Reminder Toggle
                        SwitchListTile(
                          title: const Text('Daily Reminder'),
                          subtitle: _hasReminder && _reminderTime != null
                              ? Text('Reminds you at ${_reminderTime!.format(context)}')
                              : const Text('Get notified daily'),
                          value: _hasReminder,
                          onChanged: (value) {
                            setState(() => _hasReminder = value);
                            if (value && _reminderTime == null) {
                              _selectReminderTime();
                            }
                          },
                          activeColor: AppColors.accentPurple,
                        ).animate()
                          .fadeIn(delay: const Duration(milliseconds: 600), duration: const Duration(milliseconds: 400)),

                        if (_hasReminder) ...[
                          const SizedBox(height: 8),
                          ListTile(
                            leading: const Icon(Icons.access_time_rounded),
                            title: Text(_reminderTime != null
                                ? _reminderTime!.format(context)
                                : 'Select time'),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: _selectReminderTime,
                          ).animate()
                            .fadeIn(duration: const Duration(milliseconds: 300))
                            .slideX(begin: -0.2, end: 0),
                        ],

                        const SizedBox(height: 24),

                        // Target Count Toggle
                        SwitchListTile(
                          title: const Text('Set Target Count'),
                          subtitle: _hasTarget && _targetCountController.text.isNotEmpty
                              ? Text('Target: ${_targetCountController.text} japs')
                              : const Text('Track your jap progress'),
                          value: _hasTarget,
                          onChanged: (value) {
                            setState(() => _hasTarget = value);
                          },
                          activeColor: AppColors.accentPurple,
                        ).animate()
                          .fadeIn(delay: const Duration(milliseconds: 700), duration: const Duration(milliseconds: 400)),

                        if (_hasTarget) ...[
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: _targetCountController,
                            decoration: const InputDecoration(
                              labelText: 'Target Count',
                              hintText: 'e.g., 108, 1008',
                              prefixIcon: Icon(Icons.flag_rounded),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (_hasTarget && (value == null || value.isEmpty)) {
                                return 'Please enter target count';
                              }
                              if (_hasTarget && int.tryParse(value!) == null) {
                                return 'Please enter a valid number';
                              }
                              return null;
                            },
                          ).animate()
                            .fadeIn(duration: const Duration(milliseconds: 300))
                            .slideX(begin: -0.2, end: 0),
                        ],

                        const SizedBox(height: 40),

                        // Save Button
                        ElevatedButton(
                          onPressed: _saveJupName,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(isEditMode ? 'Update Name' : 'Add Name'),
                        ).animate()
                          .fadeIn(delay: const Duration(milliseconds: 700), duration: const Duration(milliseconds: 400))
                          .slideY(begin: 0.2, end: 0),
                      ],
                    ),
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

  Widget _buildChoiceChip(String label, String selectedValue, ValueChanged<String> onSelected) {
    final isSelected = label == selectedValue;
    
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        HapticUtils.selectionClick();
        onSelected(label);
      },
      selectedColor: AppColors.accentPurple.withOpacity(0.3),
      checkmarkColor: AppColors.accentPurple,
    );
  }

  Future<void> _showEmojiPicker() async {
    HapticUtils.lightImpact();
    
    await showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          height: 300,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                'Select an Emoji',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: AppConstants.nameEmojis.length,
                  itemBuilder: (context, index) {
                    final emoji = AppConstants.nameEmojis[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedEmoji = emoji);
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _selectedEmoji == emoji
                              ? AppColors.accentPurple.withOpacity(0.2)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(emoji, style: const TextStyle(fontSize: 32)),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _selectReminderTime() async {
    HapticUtils.lightImpact();
    
    final time = await showTimePicker(
      context: context,
      initialTime: _reminderTime ?? const TimeOfDay(hour: 9, minute: 0),
    );
    
    if (time != null) {
      setState(() => _reminderTime = time);
    }
  }

  Future<void> _saveJupName() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_hasReminder && _reminderTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a reminder time')),
      );
      return;
    }

    HapticUtils.mediumImpact();

    final jupName = JupNameModel(
      id: widget.jupName?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      emoji: _selectedEmoji,
      voiceType: _selectedVoiceType,
      musicVibe: _selectedMusicVibe,
      hasReminder: _hasReminder,
      reminderTime: _hasReminder && _reminderTime != null
          ? '${_reminderTime!.hour.toString().padLeft(2, '0')}:${_reminderTime!.minute.toString().padLeft(2, '0')}'
          : null,
      targetCount: _hasTarget && _targetCountController.text.isNotEmpty
          ? int.tryParse(_targetCountController.text)
          : null,
      counter: widget.jupName?.counter ?? 0,
      createdAt: widget.jupName?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
      notificationId: widget.jupName?.notificationId ?? DateTime.now().millisecondsSinceEpoch ~/ 1000,
    );

    if (widget.jupName != null) {
      await ref.read(jupNamesProvider.notifier).updateJupName(jupName);
    } else {
      await ref.read(jupNamesProvider.notifier).addJupName(jupName);
    }

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.jupName != null ? 'Name updated!' : 'Name added!'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }
}
