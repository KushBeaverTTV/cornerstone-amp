// FineTune/Views/DesignSystem/CornerstoneTheme.swift
import AppKit

/// The Cornerstone look: true black surfaces, yellow accents, white text, sharp corners.
/// `isOn` mirrors `AppSettings.cornerstoneLook`; design tokens read it when they resolve.
enum CornerstoneTheme {
    nonisolated(unsafe) static var isOn = !isUnderTest

    /// Unit tests assert the standard macOS look, so the Cornerstone look stays off while they run.
    static let isUnderTest = ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil

    static func apply(_ on: Bool) {
        if !isUnderTest { isOn = on }
    }

    static let yellow = NSColor(srgbRed: 1.0, green: 0.84, blue: 0.04, alpha: 1)
    static let black = NSColor(srgbRed: 0, green: 0, blue: 0, alpha: 1)

    /// The accent: Cornerstone yellow, or the Mac's own accent color when the look is off.
    static let accent = NSColor(name: NSColor.Name("cornerstoneAccent")) { _ in
        isOn ? yellow : NSColor.controlAccentColor
    }
}
