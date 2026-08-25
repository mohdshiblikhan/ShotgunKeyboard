import AppKit

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    let keyboardSound = KeyboardSoundPlayer()

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Create the menu bar icon
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        statusItem.button?.title = "🔫"

        // Build the dropdown menu
        let menu = NSMenu()

        let toggle = NSMenuItem(title: "Enabled", action: #selector(toggleEnabled), keyEquivalent: "")
        toggle.state = .on
        toggle.target = self
        menu.addItem(toggle)

        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))

        statusItem.menu = menu

        // Ask for Accessibility permission, then start listening
        keyboardSound.requestAccessibilityIfNeeded()
        keyboardSound.start()
    }

    @objc func toggleEnabled(_ sender: NSMenuItem) {
        sender.state = (sender.state == .on) ? .off : .on
        keyboardSound.enabled = (sender.state == .on)
    }
}
