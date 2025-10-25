
#  Video Overlay App

A single-page Flutter application that displays a looping video with a customizable text overlay.

---

##  Overview

This app was developed as part of the **Infinitesimul Flutter App Development Test**.  
It demonstrates video playback, text overlay editing, responsive layout, and platform compatibility across **Android** and **iOS**, (TV-ready via Android TV builds).

---

##  Features

- **Video playback**
  - Auto-plays and loops continuously.
  - Uses local video on Android for reliability and remote video on iOS/Web.
- **Text overlay editor**
  - Edit overlay text content, font size, color, and font family in real time.
  - Toggle overlay editor dynamically with a floating action button.
- **Playback controls**
  - Play/Pause, Seek, Skip ±10 seconds.
  - Displays current time and duration with progress indicator.
- **Responsive design**
  - Adapts seamlessly across phones, tablets, TVs
- **Clean architecture**
  - Feature-based folder structure following **Clean Architecture + BLoC** pattern.
  - `core/` folder for shared theme, constants, and utilities.

---

##  Architecture Overview

```

lib/
│
├── core/
│   ├── constants/         → App colors & constants
│   ├── theme/             → Theme & text styles
│   ├── utils/             → Responsive utilities
│   └── widgets/           → Reusable overlay editor widget
│
├── features/
│   └── video_player/
│       ├── data/          → Video repository (handles sources)
│       ├── presentation/
│       │   ├── bloc/      → BLoC for initialization & state
│       │   └── pages/     → Main VideoPage UI
│
└── app.dart               → Root app widget

````

---

##  Dependencies

| Package | Purpose |
|----------|----------|
| `flutter_bloc` | State management |
| `video_player` | Video playback |
| `cupertino_icons` | UI icons |

---

##  How to Run

###  Prerequisites
- Flutter **3.35.7** (latest stable)
- Android Studio / Xcode configured for mobile builds
- Internet access (for remote video on iOS/Web)

###  Android
```bash
fvm flutter run -d android
````

> Plays local asset video (`assets/videos/sample.mp4`).

###  iOS

```bash
fvm flutter run -d ios
```

> Streams hosted sample video from Flutter docs.

###  TV (Android TV / Chromecast)

Build and deploy as an Android TV APK — video scales to fill the screen automatically.

---

## Approach Summary

1. **Clean, modular architecture** – core utilities separated from features.
2. **BLoC pattern** – manages initialization and controller state.
3. **Video repository abstraction** – switches between local/remote sources per platform.
4. **Dynamic overlay editor** – allows real-time text customization.
5. **Responsive layout** – scalable typography and flexible widget positioning.
6. **Material 3 theme** – consistent light blue design language.

---

---

##  Author

**Oreofe Ojomo**
Mobile Developer • Cross-platform UI Engineer
oreofeojomo@gmail.com

---

