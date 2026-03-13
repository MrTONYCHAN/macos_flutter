import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    // Modern macOS window appearance
    self.backgroundColor = NSColor.windowBackgroundColor
    self.titleVisibility = .hidden
    self.titlebarAppearsTransparent = true
    self.isMovableByWindowBackground = true
    self.styleMask.insert(.fullSizeContentView)

    if #available(macOS 11.0, *) {
      self.toolbarStyle = .unified
    }

    self.minSize = NSSize(width: 900, height: 600)

    if #available(macOS 10.12, *) {
      self.tabbingMode = .disallowed
    }

    self.isReleasedWhenClosed = false
    self.center()

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
