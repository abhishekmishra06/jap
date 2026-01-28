# ⚡ Quick Start Guide - Jup App

## 🚀 Get Running in 3 Steps

### Step 1: Install Dependencies
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### Step 2: Run the App
```bash
flutter run
```

### Step 3: Explore!
- **Splash Screen** will appear for 3 seconds
- **Home Screen** will show "No Jup Names Yet"
- **Tap the + button** to add your first name
- **Fill in the form** and save
- **Tap the card** to open actions
- **Try Speak or Play Music!**

---

## 📱 Quick Actions

### Add a Name
1. Tap **+ Add Name** button
2. Tap emoji to change it
3. Enter name (e.g., "Radha")
4. Select voice type
5. Select music vibe
6. Optional: Enable reminder
7. Tap **Add Name**

### Use a Name
1. Tap any name card
2. Bottom sheet appears
3. Tap **Speak** to hear TTS
4. Tap **Play Music** for audio

### Configure Settings
1. Tap **Settings** icon (top right)
2. Toggle dark mode
3. Adjust volume
4. Set default action
5. Changes save automatically

---

## 🎵 Adding Real Audio (Optional)

Want real sounds? Add these files:

```bash
# Create sounds
mkdir -p assets/sounds
cd assets/sounds

# Add your MP3 files:
# - startup_1.mp3, startup_2.mp3, startup_3.mp3
# - lofi_chill.mp3
# - romantic_soft.mp3
# - happy_upbeat.mp3
# - calm_ambient.mp3
# - dreamy_aesthetic.mp3
```

Then update `audio_service.dart` to load actual files.

---

## 🐛 Quick Troubleshooting

### Build Issues?
```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### Notification Not Working?
- Check app permissions in device settings
- Enable notifications for Jup

### Audio Not Playing?
- Check device volume
- Check in-app volume (Settings)
- Ensure audio files exist (if using custom audio)

---

## ✅ Checklist for Testing

- [ ] App launches without crash
- [ ] Splash screen shows
- [ ] Can add a name
- [ ] Can edit a name
- [ ] Can delete a name (swipe)
- [ ] TTS speaks the name
- [ ] Settings persist
- [ ] Dark mode works
- [ ] Notifications schedule (if enabled)
- [ ] Haptic feedback works

---

## 📚 Next Steps

1. **Test**: Try all features
2. **Customize**: Change colors/themes
3. **Extend**: Add more features
4. **Deploy**: Build for release

---

## 🆘 Need Help?

- Read: `README.md` (comprehensive guide)
- Read: `SETUP.md` (detailed setup)
- Read: `PROJECT_SUMMARY.md` (architecture)
- Check: Flutter doctor (`flutter doctor -v`)

---

**That's it! You're ready to use Jup! 💜**

*Simple. Beautiful. Emotional.*
