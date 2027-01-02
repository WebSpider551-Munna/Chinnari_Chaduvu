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

## What's New in v1.4.2

- **Illustrated Storybook Subjects Screen Redesign (`lib/screens/subjects_screen.dart`):**
  - Exact visual language matching the Study Buddy homepage and approved mockup: pastel sky & meadow hero with back button, **STUDY BUDDY** header, **profile switcher pill**, wooden **"Choose a Subject"** signboard with green leaves (tap to switch **UKG / Class 1**), and pointing 3D lion cub mascot
  - Five pastel illustrated subject cards (**Maths**, **English**, **Telugu** with proper `అక్షరాలు మరియు పదాలు`, **Hindi** with `अक्षर और शब्द`, and full-width **EVS**) with custom 3D illustrations, live completion progress bars, and tactile **Continue →** pill buttons
  - Lavender **"You are doing great!"** motivational rewards banner with 3D trophy & golden shooting stars opening the Sticker Album

## Earlier Releases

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
