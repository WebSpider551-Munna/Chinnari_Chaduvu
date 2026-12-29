# Chinnari Chaduvu (చిన్నారి చదువు)

A kid-safe, offline-friendly Flutter Android learning app for **UKG and Class 1 CBSE** students. Topics are explained in **simple Telugu** with colourful widget/emoji/vector infographic cards, Telugu voice narration (`te-IN`), voice/text Q&A, and one interactive practice question per topic.

- **No ads · No login · No Firebase · No external image dependencies**
- **Portrait-first design** with large rounded tactile buttons and readable Telugu typography

## Download (Android APK)

Download the latest installable APK from the **[GitHub Releases](https://github.com/WebSpider551-Munna/Chinnari_Chaduvu/releases/latest)** page under **Assets**:

| Platform | File | Notes |
| --- | --- | --- |
| Android (All devices) | `Chinnari_Chaduvu-vX.Y.Z-universal.apk` | Works on all Android 7.0+ phones |
| Android (64-bit phones) | `Chinnari_Chaduvu-vX.Y.Z-arm64-v8a.apk` | Smaller download for modern devices |
| Checksums | `SHA256SUMS.txt` | Verify APK integrity |

*Windows (`.exe`), macOS, and Linux installers can be added to the same Releases workflow later when desktop targets are enabled.*

## What's New in v1.1

- **Custom App Icon & Animated Splash Screen** on warm cream background
- **Tap-to-Hear Visual Cards** — tap any individual tile, shape, colour, comparison, or equation to hear it spoken aloud
- **Bilingual Voice Toggle & Speed Control** — switch between **TE (తెలుగు)** / **EN** and **Slow / Normal** narration speed
- **Offline Sound Effects & Animations** — tap pops, star reward chimes, gentle retry boop, mute toggle, wrong-answer shake, and flying star animation into **My Stars**
- **Parent Gate** — quick math lock protecting **Parent Screen** and **Reset Progress**
- **Bundled Noto Sans Telugu Font** for crisp, consistent Telugu rendering across all Android brands

## Screens Included

1. **Home Screen** — Choose **UKG** or **Class 1**, view **My Stars**, open **Ask AI** or **Parent Screen**
2. **Subjects Screen** — **Maths, English, EVS, Telugu, Hindi** with live progress counts and class switcher
3. **Topic List Screen** — Shows star status for every completed and pending topic
4. **Lesson Screen** — Colourful infographic visual card, 2–3 line simple Telugu explanation, optional EN Hint toggle, **Listen** button (`flutter_tts`, `te-IN`), **Previous / Next**, and **Try Yourself**
5. **Try Yourself Screen** — 1 picture-based MCQ; correct answer triggers confetti + `+1 My Star`, wrong answer encourages `"Malli try chey!"`
6. **Ask AI Screen** — Big mic button (`speech_to_text`), text input box, starter chips, max 3-line simple Telugu answer with matching visual card, Listen button, and link to the full lesson (offline on-device matcher + simple `+/-` math solver)
7. **Parent Screen** — Total stars, completed topics list, subject-wise progress bars, and confirmed Reset Progress button

## Project Structure

```text
lib/
├── main.dart                     # Portrait lock, ThemeData, ProgressService bootstrap
├── theme/app_theme.dart          # Kid-safe bright colour tokens & typography
├── models/
│   ├── topic.dart                # Topic, VisualData, PracticeOption, SubjectInfo
│   └── progress.dart             # UserProgress model
├── data/
│   └── topics.dart               # 26 topics (22 CBSE requested + 4 Telugu/Hindi starter)
├── services/
│   ├── progress_service.dart     # shared_preferences local storage
│   ├── tts_service.dart          # flutter_tts configured for te-IN
│   ├── stt_service.dart          # speech_to_text (te_IN / en_IN fallback)
│   └── ask_ai_service.dart       # Offline math & keyword matcher
├── widgets/
│   ├── big_button.dart           # Chunky rounded tactile button
│   ├── star_badge.dart           # Gold star pill counter
│   ├── shape_painter.dart        # CustomPaint geometric shapes
│   ├── infographic_card.dart     # Multi-layout visual learning card
│   ├── listen_button.dart        # Telugu TTS Listen/Stop control
│   ├── confetti_overlay.dart     # Custom canvas confetti animation
│   └── subject_card.dart         # Colour-coded subject tile with progress bar
└── screens/
    ├── home_screen.dart
    ├── subjects_screen.dart
    ├── topic_list_screen.dart
    ├── lesson_screen.dart
    ├── try_yourself_screen.dart
    ├── ask_ai_screen.dart
    └── parent_screen.dart
```

## Adding More Topics

Open `lib/data/topics.dart` and append a new `Topic(...)` entry to `allTopics`. Every topic supports:

`id`, `classLevel`, `subject`, `titleEn`, `titleTe`, `visualData`, `explanationTe`, `explanationEn`, `practiceQuestion`, `options`, `correctAnswer`, and `keywords`.

## Run & Verify Locally

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Build Release APK

```bash
# Quick unsigned/debug-signed release APK for testing on an Android phone
flutter build apk --release

# Output file location:
# build/app/outputs/flutter-apk/app-release.apk
```

### Installing on Your Phone

1. Copy `build/app/outputs/flutter-apk/app-release.apk` to your Android device (or connect via USB and run `flutter install --release`).
2. Allow **Install unknown apps** if prompted.
3. For best Telugu voice narration, enable Google **Telugu (India)** voice data under:
   *Android Settings → Accessibility / System → Text-to-speech output → Preferred engine → Voice data*.

### Signing for Play Store Distribution

1. Generate a release keystore:
   ```bash
   keytool -genkey -v -keystore ~/chinnari-release-key.jks \
     -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. Create `android/key.properties` (keep it out of git!) with `storePassword`, `keyPassword`, `keyAlias`, and `storeFile`.
3. Configure `signingConfigs.release` in `android/app/build.gradle.kts` to read from `key.properties`.
4. Run `flutter build apk --release` (or `flutter build appbundle --release` for Google Play).
