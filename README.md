# 🔫 ShotgunKeyboard

> **Turn every keystroke on macOS into a satisfying shotgun blast.**

A lightweight, menu-bar utility app for macOS that plays a shotgun sound effect in real-time as you type anywhere across the system.

---

## 📖 Backstory & Inspiration

Created as a fun side project inspired by a viral Instagram reel showcasing a mechanical keyboard that plays shotgun sounds with every key press. Built using Swift, AppKit, and AVFoundation to bring that chaotic energy to any macOS keyboard!

---

## ✨ Features

- 💥 **Universal Keystroke Audio**: Detects keyboard presses globally across all apps and plays a crisp shotgun audio effect.
- ⚡ **Zero-Lag Audio Pooling**: Implements a round-robin pool of multiple pre-warmed `AVAudioPlayer` instances to handle ultra-fast typing without stutter, lag, or sound cutoff.
- 🪟 **Discreet Menu Bar App**: Runs quietly in the macOS status bar (`🔫` icon) with no Dock icon or annoying empty windows (`LSUIElement = true`).
- 🎛️ **Quick Toggle**: Enable or disable sound at any moment via the menu bar dropdown, or quit anytime with `⌘Q`.
- 🔋 **Lightweight & Native**: 100% native Swift with minimal resource footprint.

---

## 🛠️ Requirements

- **macOS**: 13.0 or later (Ventura / Sonoma / Sequoia)
- **Xcode**: 15.0 or later (to build from source)
- **Permissions**: macOS Accessibility permission (required to detect system-wide keystrokes)

---

## 🚀 Getting Started

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/ShotgunKeyboard.git
cd ShotgunKeyboard
```

### 2. Open & Build in Xcode
1. Open `ShotgunKeyboard/ShotgunKeyboard.xcodeproj` in Xcode:
   ```bash
   open ShotgunKeyboard/ShotgunKeyboard.xcodeproj
   ```
2. Press **`⌘ + R`** (or click the **Play** button) to build and run the app.

---

## 🔐 Granting Accessibility Permissions

Because ShotgunKeyboard detects key presses across the entire operating system, macOS requires Accessibility permissions:

1. When you first launch the app, macOS will prompt you with an Accessibility dialog.
2. Click **Open System Settings** (or navigate manually to **System Settings > Privacy & Security > Accessibility**).
3. Find **ShotgunKeyboard** in the list and toggle the switch to **ON**.
4. Start typing — you'll immediately hear shotgun sounds with every keystroke!

> [!NOTE]
> If key sounds do not trigger immediately after granting permissions, quit the app (`⌘Q` from the menu bar icon) and relaunch it.

---

## 🏗️ How It Works Under the Hood

- **Global Event Monitoring**: Uses `NSEvent.addGlobalMonitorForEvents(matching: .keyDown)` to listen for system-wide keydown events without intercepting or blocking standard keyboard input.
- **Audio Concurrency (Player Pool)**: Single audio players restart playback from 0s if triggered before finishing. To support typing speeds upwards of 100+ WPM, `KeyboardSoundPlayer` maintains a pool of pre-buffered `AVAudioPlayer` instances and cycles through them sequentially.
- **Menu Bar Lifecycle**: Configured with `LSUIElement = YES` and managed via `NSStatusBar.system.statusItem` for an unobtrusive background experience.

---

## 🤝 Contributing

Contributions, feature suggestions, and pull requests are welcome!
Ideas for future enhancements:
- 🔊 Sound volume slider in the menu bar dropdown
- 🎵 Sound pack selector (e.g., typewriter, 8-bit blaster, mechanical switches)
- ⌨️ Global hotkey to quickly mute/unmute

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
