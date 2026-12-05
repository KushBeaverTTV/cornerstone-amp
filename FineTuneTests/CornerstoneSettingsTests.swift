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
        settings.masterBoost = 1.75
        settings.cornerstoneLook = false
        let decoded = try JSONDecoder().decode(AppSettings.self, from: JSONEncoder().encode(settings))
        #expect(decoded.masterBoost == 1.75)
        #expect(!decoded.cornerstoneLook)
    }

    @Test("A saved master boost outside 1x to 2.5x is brought back into range")
    func clamped() throws {
        #expect(try decode(#"{"masterBoost": 40}"#).masterBoost == 2.5)
        #expect(try decode(#"{"masterBoost": 0}"#).masterBoost == 1.0)
        #expect(try decode(#"{"masterBoost": -3}"#).masterBoost == 1.0)
    }

    @Test("Master boost stops at 150%, then 200%, then 250% as each warning is confirmed")
    func ceilings() {
        #expect(AppSettings.allowedMasterBoost(2.5, ceiling: .safe) == 1.5)
        #expect(AppSettings.allowedMasterBoost(1.4, ceiling: .safe) == 1.4)
        #expect(AppSettings.allowedMasterBoost(1.8, ceiling: .high) == 1.8)
        #expect(AppSettings.allowedMasterBoost(9.0, ceiling: .high) == 2.0)
        #expect(AppSettings.allowedMasterBoost(9.0, ceiling: .nuclear) == 2.5)
        #expect(AppSettings.allowedMasterBoost(.nan, ceiling: .nuclear) == 1.0)
        #expect(AppSettings.BoostCeiling.safe.next == .high)
        #expect(AppSettings.BoostCeiling.high.next == .nuclear)
        #expect(AppSettings.BoostCeiling.nuclear.next == nil)
    }

    @Test("An app's own boost times the all-apps boost never passes the ceiling")
    func totalBoostStaysInRange() {
        for ceiling in [AppSettings.BoostCeiling.safe, .high, .nuclear] {
            for level in BoostLevel.allCases {
                for master in [Float(1.0), 1.25, 1.5, 2.0, 2.5, 40] {
                    let total = AppSettings.totalBoost(appBoost: level.rawValue, masterBoost: master, ceiling: ceiling)
                    #expect(total >= 1.0 && total <= ceiling.limit)
                }
            }
        }
        #expect(AppSettings.totalBoost(appBoost: 4, masterBoost: 2, ceiling: .safe) == 1.5)
        #expect(AppSettings.totalBoost(appBoost: 4, masterBoost: 2, ceiling: .high) == 2.0)
        #expect(AppSettings.totalBoost(appBoost: 4, masterBoost: 2, ceiling: .nuclear) == 2.5)
        #expect(AppSettings.totalBoost(appBoost: 1, masterBoost: 1.2, ceiling: .safe) == 1.2)
        #expect(AppSettings.totalBoost(appBoost: .nan, masterBoost: 1.2, ceiling: .safe) == 1.2)
    }
}
