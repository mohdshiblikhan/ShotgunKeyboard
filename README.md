# ShotgunKeyboard

> Turn every keystroke on macOS into a shotgun sound effect.

A lightweight macOS menu bar utility that plays a shotgun sound effect in real time as you type anywhere across the system.

[![macOS](https://img.shields.io/badge/macOS-13.0+-black?style=flat&logo=apple)](https://www.apple.com/macos/)
[![Swift](https://img.shields.io/badge/Swift-5.0+-F05138?style=flat&logo=swift)](https://swift.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Download App](https://img.shields.io/github/v/release/mohdshiblikhan/ShotgunKeyboard?label=Download%20App&logo=apple)](https://github.com/mohdshiblikhan/ShotgunKeyboard/releases/tag/v1.0.0)

---

## Background

ShotgunKeyboard was created as a fun side project inspired by an Instagram reel showcasing a mechanical keyboard with shotgun sound effects. Built with Swift, AppKit, and AVFoundation, this app brings that experience natively to macOS.

---

## Features

- **Global Keystroke Detection**: Listens for key presses across all applications and triggers a shotgun sound effect.
- **Zero-Latency Audio Pool**: Uses a round-robin pool of pre-warmed `AVAudioPlayer` instances to handle rapid typing without sound cutoffs or delay.
- **Menu Bar Utility**: Runs quietly in the macOS status bar under a `🔫` icon, with no Dock clutter or empty windows (`LSUIElement = true`).
- **Toggle on/off**: Click the `🔫` icon to easily mute or unmute audio playback, or quit using `Cmd + Q`.
- **Native & Lightweight**: Minimal CPU and memory footprint.

---

## Installation

### Method 1: Download Pre-built App (Recommended)

1. Go to the [Releases](https://github.com/your-username/ShotgunKeyboard/releases/latest) page.
2. Download `ShotgunKeyboard.zip` and extract it.
3. Move `ShotgunKeyboard.app` to your `/Applications` folder.
4. **Opening for the first time**:
   - Right-click (or Control-click) `ShotgunKeyboard.app` and select **Open**.
   - Click **Open** in the macOS verification prompt.
   - *Note*: If macOS blocks the app from opening, run the following command in Terminal:
     ```bash
     xattr -cr /Applications/ShotgunKeyboard.app
     ```

---

### Method 2: Build from Source

#### Requirements
- macOS 13.0 or later
- Xcode 15.0 or later

```bash
# Clone the repository
git clone https://github.com/your-username/ShotgunKeyboard.git
cd ShotgunKeyboard

# Open project in Xcode
open ShotgunKeyboard/ShotgunKeyboard.xcodeproj
```

In Xcode, press `Cmd + R` to build and run the application.

---

## Accessibility Permissions

Because ShotgunKeyboard monitors key presses globally across macOS, it requires Accessibility permissions:

1. On launch, macOS will display an Accessibility permission prompt.
2. Open **System Settings > Privacy & Security > Accessibility**.
3. Enable the toggle next to **ShotgunKeyboard**.
4. If keystroke sounds do not begin immediately, quit the app from the menu bar and launch it again.

---

## Technical Architecture

- **Global Event Monitoring**: Utilizes `NSEvent.addGlobalMonitorForEvents(matching: .keyDown)` to listen for system-wide keydown events without intercepting or modifying input.
- **Concurrent Audio Playback**: Standard single `AVAudioPlayer` instances restart if triggered before finishing. To support typing speeds above 100+ WPM, `KeyboardSoundPlayer` maintains a pool of pre-buffered `AVAudioPlayer` instances and cycles through them sequentially.
- **Background Lifecycle**: Configured with `LSUIElement = YES` and managed via `NSStatusBar.system.statusItem` displaying the `🔫` icon in the macOS menu bar.

---

## Contributing

Contributions and feature suggestions are welcome. Potential future improvements:
- Volume slider in the menu bar menu
- Multiple selectable sound packs
- Global keyboard shortcut to toggle audio

---

## License

This project is licensed under the [MIT License](LICENSE).
