// FineTuneTests/CornerstoneSettingsTests.swift
import Foundation
import Testing
@testable import FineTune

@Suite("Cornerstone settings")
struct CornerstoneSettingsTests {
    private func decode(_ json: String) throws -> AppSettings {
        try JSONDecoder().decode(AppSettings.self, from: Data(json.utf8))
    }

    @Test("Settings saved by FineTune get the Cornerstone look and no boost")
    func defaults() throws {
        let settings = try decode("{}")
        #expect(settings.cornerstoneLook)
        #expect(settings.masterBoost == 1.0)
    }

    @Test("Master boost round-trips")
    func roundTrip() throws {
        var settings = AppSettings()
        settings.masterBoost = 2.5
        settings.cornerstoneLook = false
        let decoded = try JSONDecoder().decode(AppSettings.self, from: JSONEncoder().encode(settings))
        #expect(decoded.masterBoost == 2.5)
        #expect(!decoded.cornerstoneLook)
    }

    @Test("A master boost outside 1x to 4x is brought back into range")
    func clamped() throws {
        #expect(try decode(#"{"masterBoost": 40}"#).masterBoost == 4.0)
        #expect(try decode(#"{"masterBoost": 0}"#).masterBoost == 1.0)
        #expect(try decode(#"{"masterBoost": -3}"#).masterBoost == 1.0)
    }
}
