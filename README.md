# Study Buddy — *Learn with fun* 🦁🦁

A kid-safe, offline-friendly Flutter Android learning app for **UKG and Class 1 CBSE** students featuring a cheerful **two cute lion cubs** theme. Topics are explained in **simple Telugu** with colourful tap-to-hear infographic cards, Telugu/English voice narration, 3-question randomized mini-quizzes, daily streaks, collectible stickers, multi-child local profiles, a smarter offline Ask AI assistant, and Parent Insights.

- **No ads · No login · No Firebase · No external image dependencies**
- **Portrait-first design** with large rounded tactile buttons and bundled **Noto Sans Telugu** fonts

## Download (Android APK)

Download the latest installable APK from the **[GitHub Releases](https://github.com/WebSpider551-Munna/Chinnari_Chaduvu/releases/latest)** page under **Assets**:

| Platform | File | Notes |
| --- | --- | --- |
| Android (All devices) | `Study_Buddy-vX.Y.Z-universal.apk` | Works on all Android 7.0+ phones |
| Android (64-bit phones) | `Study_Buddy-vX.Y.Z-arm64-v8a.apk` | Smaller download for modern devices |
| Checksums | `SHA256SUMS.txt` | Verify APK integrity |

*Note: The Android `applicationId` remains `com.chinnarichaduvu.app` so updates install smoothly over earlier builds without losing saved stars, profiles, or streaks.*

## What's New in v1.3.0

- **Smarter Offline Ask AI (`lib/services/ask_ai_service.dart`):**
  - Multiplication **tables of 1–5** (`"Table of 2"`, `"3 ఎక్కం"`)
  - Simple `+`, `−`, `×` arithmetic (`"3 x 4"`, `"2 + 3"`)
  - **Before / After / Between** (`"after 12"`, `"before 7"`, `"between 5 and 7"`)
  - **Bigger / Smaller / More / Less** comparisons (`"bigger 7 or 4"`)
  - Letter-by-letter **Spelling Helper** (`"spell mango"`, `"spelling of lion"`) with 55+ UKG/Class 1 words in `lib/data/spelling_words.dart`
  - **Recent Questions** history row persisted per child profile for one-tap replay
- **Multi-Child Local Profiles (`lib/models/profile.dart`, `lib/widgets/profile_switcher_bar.dart`, `lib/widgets/parent_profiles_card.dart`):** Add 2+ sibling profiles on one family phone (separate stars, streaks, completed topics, weak topics, and history), with automatic seamless migration of earlier single-profile data
- **Parent Weekly Summary & Export (`lib/widgets/weekly_summary_card.dart`):** Pure-Flutter 7-day learning bar chart, weekly quiz/active-day totals, **Practice Next (Weak Topics)** with direct lesson shortcut, and one-tap **Export** report to clipboard
- **Optional Future Online AI Mode:** Offline kid-safe mode stays default; parents can optionally enable their own HTTPS proxy URL (no API keys stored inside the app) with automatic offline fallback

## Earlier Releases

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
