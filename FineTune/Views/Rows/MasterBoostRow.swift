// FineTune/Views/Rows/MasterBoostRow.swift
import SwiftUI

/// One slider that makes every app louder at once, on top of each app's own volume and boost.
struct MasterBoostRow: View {
    @Binding var value: Double
    let highBoostUnlocked: Bool
    let onUnlock: () -> Void

    @State private var isConfirming = false

    /// Height the row takes from the popup, so the scroll area can give it back.
    static var reservedHeight: CGFloat {
        DesignTokens.Dimensions.rowContentHeight + 8 + DesignTokens.Spacing.sm
    }

    private var range: ClosedRange<Double> {
        let ceiling = highBoostUnlocked ? AppSettings.masterBoostRange.upperBound : AppSettings.masterBoostSafeLimit
        return Double(AppSettings.masterBoostRange.lowerBound)...Double(ceiling)
    }

    var body: some View {
        Group {
            if isConfirming {
                warning
            } else {
                controls
            }
        }
        .padding(.horizontal, DesignTokens.Spacing.md)
        .frame(height: DesignTokens.Dimensions.rowContentHeight + 8)
        .background(
            RoundedRectangle(cornerRadius: DesignTokens.Dimensions.rowRadius)
                .fill(DesignTokens.Colors.glassFill)
        )
        .overlay(
            RoundedRectangle(cornerRadius: DesignTokens.Dimensions.rowRadius)
                .strokeBorder(
                    value > 1.001 || isConfirming
                        ? DesignTokens.Colors.accentPrimary.opacity(0.6)
                        : DesignTokens.Colors.glassRowBorder,
                    lineWidth: 0.5
                )
        )
    }

    /// Second step of unlocking: the user has pressed the lock and must confirm here.
    private var warning: some View {
        HStack(spacing: DesignTokens.Spacing.sm) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 12))
                .foregroundStyle(DesignTokens.Colors.accentPrimary)
            Text("Above 150% can damage speakers and hearing.")
                .font(.system(size: 11))
                .foregroundStyle(DesignTokens.Colors.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Spacer(minLength: 0)
            Button("Cancel") { isConfirming = false }
                .controlSize(.small)
            Button("Allow 200%") {
                onUnlock()
                isConfirming = false
            }
            .controlSize(.small)
            .tint(DesignTokens.Colors.accentPrimary)
        }
    }

    private var controls: some View {
        HStack(spacing: DesignTokens.Spacing.sm) {
            Image(systemName: value > 1.001 ? "speaker.wave.3.fill" : "speaker.wave.2.fill")
                .font(.system(size: 12))
                .foregroundStyle(value > 1.001 ? DesignTokens.Colors.accentPrimary : DesignTokens.Colors.interactiveDefault)
                .frame(width: DesignTokens.Dimensions.iconSize)
            Text("ALL APPS")
                .font(DesignTokens.Typography.sectionHeader)
                .tracking(DesignTokens.Typography.sectionHeaderTracking)
                .foregroundStyle(DesignTokens.Colors.textSecondary)
            Slider(value: $value, in: range, step: 0.05)
                .controlSize(.small)
                .tint(DesignTokens.Colors.accentPrimary)
                .accessibilityLabel("Boost for all apps")
            Text("\(Int((value * 100).rounded()))%")
                .font(DesignTokens.Typography.percentage)
                .foregroundStyle(value > 1.001 ? DesignTokens.Colors.accentPrimary : DesignTokens.Colors.textSecondary)
                .frame(width: DesignTokens.Dimensions.percentageWidth + 6, alignment: .trailing)
            Button("Reset boost", systemImage: "arrow.counterclockwise") { value = 1.0 }
                .labelStyle(.iconOnly)
                .buttonStyle(.plain)
                .font(.system(size: 11))
                .foregroundStyle(DesignTokens.Colors.interactiveDefault)
                .opacity(value > 1.001 ? 1 : 0)
                .disabled(value <= 1.001)
                .help("Back to 100%")
            if !highBoostUnlocked {
                Button("Allow more than 150%", systemImage: "lock.fill") { isConfirming = true }
                    .labelStyle(.iconOnly)
                    .buttonStyle(.plain)
                    .font(.system(size: 11))
                    .foregroundStyle(DesignTokens.Colors.interactiveDefault)
                    .help("Stops at 150%. Click to allow up to 200% until the app is quit.")
            }
        }
        .help("Makes every app louder. Each app's own volume and boost still apply on top.")
    }
}
