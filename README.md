# Study Buddy — *Learn with fun* 🦁🦁

A kid-safe, offline-friendly Flutter Android learning app for **UKG and Class 1 CBSE** students featuring a cheerful **two cute lion cubs** theme. Topics are explained in **simple Telugu** with colourful tap-to-hear infographic cards, Telugu/English voice narration, 3-question randomized mini-quizzes, daily streaks, collectible stickers, and Ask AI.

- **No ads · No login · No Firebase · No external image dependencies**
- **Portrait-first design** with large rounded tactile buttons and bundled **Noto Sans Telugu** fonts

## Download (Android APK)

Download the latest installable APK from the **[GitHub Releases](https://github.com/WebSpider551-Munna/Chinnari_Chaduvu/releases/latest)** page under **Assets**:

| Platform | File | Notes |
| --- | --- | --- |
| Android (All devices) | `Chinnari_Chaduvu-vX.Y.Z-universal.apk` | Works on all Android 7.0+ phones |
| Android (64-bit phones) | `Chinnari_Chaduvu-vX.Y.Z-arm64-v8a.apk` | Smaller download for modern devices |
| Checksums | `SHA256SUMS.txt` | Verify APK integrity |

*Note: The Android `applicationId` remains `com.chinnarichaduvu.app` so updates install smoothly over v1.0/v1.1 builds without losing stars or streaks.*

## What's New in v1.2.0

- **Rebranded to Study Buddy** (*"Learn with fun"*) with a warm golden **two cute little lion cubs** theme and brand-new app icon + splash screen
- **3-Question Randomized Mini-Quizzes** — powered by `lib/data/quiz_bank.dart`, every topic pulls up to 3 shuffled picture MCQs
- **42 Curriculum Topics** (+16 new topics across Telugu Gunintalu/Colours/Days/Numbers, Hindi Vyanjan/Ginti/Colours & Animals, UKG Pre-Number/Missing Numbers/Rhyming/Phonics, and EVS Family/Healthy Food/Seasons/Transport/Helpers)
- **Daily Streak & Collectible Sticker Album** — 1 lesson/quiz a day builds a 🔥 streak, and stars unlock cute lion & jungle stickers (`lib/screens/stickers_screen.dart`)
- **Auto-Read & Read-Along Highlighting** — optional Auto-Read toggle with live golden sentence highlighting as `flutter_tts` reads each line aloud
- *(Finger Tracing Board intentionally excluded as requested)*

## Screens Included

1. **Splash Screen** — Animated two lion cubs mascot, **Study Buddy**, and **Learn with fun**
2. **Home Screen** — UKG / Class 1 picker, **My Stars**, Streak pill, **My Stickers & Streak**, **Ask AI**, and math-gated **Parent Screen**
3. **Subjects Screen** — **Maths, English, EVS, Telugu, Hindi** with live progress counts
4. **Topic List Screen** — Completed star status for all 42 topics
5. **Lesson Screen** — Tap-to-hear infographic cards, live sentence highlighting, bilingual TE/EN & Slow/Normal/Auto-Read controls, Prev/Next, and Mini-Quiz
6. **Try Yourself (Mini-Quiz)** — 3-question randomized picture quiz, confetti, flying star, sticker unlock banner, gentle shake + `"Malli try chey!"` on wrong picks
7. **Stickers & Streak Screen** — Daily streak counter, next sticker progress bar, and tappable 9-sticker album
8. **Ask AI Screen** — Mic (`speech_to_text`) + text box, offline math & keyword matcher, max 3-line simple Telugu answer + visual card
9. **Parent Screen** — Stars, streak, subject-wise progress bars, completed topics list, sound/voice/auto-read settings, and math-gated Reset Progress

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
git tag -a v1.2.1 -m "Study Buddy v1.2.1"
git push origin v1.2.1
```
