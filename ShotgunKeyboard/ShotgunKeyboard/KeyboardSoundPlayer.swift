import AppKit
import AVFoundation

class KeyboardSoundPlayer {
    var enabled = true
    private var players: [AVAudioPlayer] = []
    private var nextPlayerIndex = 0
    private var monitor: Any?

    init() {
        guard let url = Bundle.main.url(forResource: "shotgun", withExtension: "wav") else {
            NSLog("⚠️ Could not find shotgun.wav in the app bundle")
            return
        }
        NSLog("✅ Found file at: \(url)")

        players = (0..<4).compactMap { i in
            do {
                let p = try AVAudioPlayer(contentsOf: url)
                p.prepareToPlay()
                return p
            } catch {
                NSLog("⚠️ Player \(i) failed to load: \(error)")
                return nil
            }
        }
        NSLog("✅ Loaded \(players.count) players")
    }

    func requestAccessibilityIfNeeded() {
        let opts = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
        AXIsProcessTrustedWithOptions(opts)
    }

    func start() {
        monitor = NSEvent.addGlobalMonitorForEvents(matching: .keyDown) { [weak self] _ in
            self?.fire()
        }
    }

    private func fire() {
        guard enabled, !players.isEmpty else {
            NSLog("🔇 fire() called but skipped — enabled: \(enabled), players: \(players.count)")
            return
        }
        let player = players[nextPlayerIndex]
        nextPlayerIndex = (nextPlayerIndex + 1) % players.count
        player.currentTime = 0
        let success = player.play()
        NSLog("🔫 play() returned: \(success)")
    }

    deinit {
        if let monitor { NSEvent.removeMonitor(monitor) }
    }
}

