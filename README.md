# Study Buddy — *Learn with fun* 🦁🦁

A kid-safe, offline-friendly Flutter Android learning app for **UKG and Class 1 CBSE** students featuring a cheerful **two cute lion cubs** theme. Topics are explained in **simple Telugu** with colourful tap-to-hear infographic cards, Telugu/English voice narration, 3-question randomized mini-quizzes, daily streaks, collectible stickers, multi-child local profiles, a smarter offline Ask AI assistant, and Parent Insights.

- **No ads · No login · No Firebase · No external image dependencies**
- **Portrait-first design** with large rounded tactile buttons and bundled **Noto Sans Telugu** fonts

## Download (Android APK)

Download the latest installable APK from the **[GitHub Releases](https://github.com/WebSpider551-Munna/Study-Buddy/releases/latest)** page under **Assets**:

| Platform | File | Notes |
| --- | --- | --- |
| Android (All devices) | `Study_Buddy-vX.Y.Z-universal.apk` | Works on all Android 7.0+ phones |
| Android (64-bit phones) | `Study_Buddy-vX.Y.Z-arm64-v8a.apk` | Smaller download for modern devices |
| Checksums | `SHA256SUMS.txt` | Verify APK integrity |

*Note: The Android `applicationId` remains `com.chinnarichaduvu.app` so updates install smoothly over earlier builds without losing saved stars, profiles, or streaks.*

## What's New in v1.4.3

- **Illustrated Storybook Lesson Screen Redesign (`lib/screens/lesson_screen.dart`):**
  - Warm cream backdrop with soft sky-blue/leaf top wash and flowering bottom meadow (`lesson_bottom_grass.png`) matching the Study Buddy Home & Subjects screens
  - **Lesson Info Banner** tinted by each subject's Phase 2 palette with 3D subject icon (`subject_maths_icon.png`, `subject_english_icon.png`, `subject_telugu_icon.png`, `subject_hindi_icon.png`, `subject_evs_icon.png`), subject badge, English/Telugu titles, and `1 / N` mini progress bar
  - **Large Illustrated Teaching Card** featuring the sitting pointing lion cub mascot (`lesson_stage_bg.jpg`), dynamic wooden easel that updates live as kids tap any item, **`Listen and Learn`** speaker button, and prominent **Play / Pause / Replay** audio bar with progress slider, timer, and mute toggle
  - **5 Pastel "Let's Learn More!" Infographic Cards** (`1–5` counting emoji clusters + horizontal scroll for larger lessons) and tactile **Previous / Quiz Time / Next** pill buttons
  - Tap the Lesson Info banner or `TE`/`EN` tune chip to open full Telugu/English read-along explanation & voice speed controls

## Earlier Releases

- **v1.4.2:** Illustrated Storybook Subjects Screen redesign with custom 3D illustrations, wooden **"Choose a Subject"** signboard, 5 pastel subject cards with real completion bars, and lavender trophy rewards banner
- **v1.4.1:** Illustrated Storybook Home Screen redesign with custom 3D lion-cub artwork, bundled **Fredoka** + **Nunito** fonts, **Your Learning Journey** circular progress ring, UKG/Class 1 cards, 3-column Explore More cards, and rounded bottom dock
- **v1.4.0:** Modern Learning Dashboard palette (`mint`, `sky`, `lavender`, `peach`) and small-screen (`360×640`) responsive overflow fixes

- **v1.3.0:** Smarter offline Ask AI (tables 1–5, `+`/`−`/`×`, before/after/between, bigger/smaller, spelling helper, recent history), multi-child local profiles with legacy migration, weekly summary bar chart & clipboard export, weak topics (*Practice Next*), and optional parent-locked HTTPS AI proxy mode
- **v1.2.0:** Rebrand to **Study Buddy** (*"Learn with fun"*), two cute lion cubs mascot & theme, 42 curriculum topics, 3-question randomized mini-quizzes, daily streak & collectible sticker album, Auto-Read & read-along highlighting
- **v1.1.0:** Custom app icon & splash screen, tap-to-hear visual cards, TE/EN & Slow/Normal voice controls, offline WAV chimes, shake & flying-star animations, Parent Gate, bundled Noto Sans Telugu fonts
- **v1.0.0:** Initial MVP launch across UKG & Class 1 CBSE

## Run & Verify Locally

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Build & Release

Push a version tag (`v*`) to trigger the automated [GitHub Actions release workflow](.github/workflows/release.yml) that runs `flutter analyze`, `flutter test`, builds both universal and `arm64-v8a` APKs + `SHA256SUMS.txt`, and publishes them under **GitHub Releases → Assets**:

```bash
git tag -a v1.3.1 -m "Study Buddy v1.3.1"
git push origin v1.3.1
```
