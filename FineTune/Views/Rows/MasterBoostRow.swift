// FineTune/Views/Rows/MasterBoostRow.swift
import SwiftUI

/// One slider that makes every app louder at once, on top of each app's own volume and boost.
struct MasterBoostRow: View {
    @Binding var value: Double
    let ceiling: AppSettings.BoostCeiling
    let onUnlock: () -> Void

    @State private var isConfirming = false

    /// Height the row takes from the popup, so the scroll area can give it back.
    static var reservedHeight: CGFloat {
        DesignTokens.Dimensions.rowContentHeight + 8 + DesignTokens.Spacing.sm
    }

    private var range: ClosedRange<Double> { 1.0...Double(ceiling.limit) }

    private func percent(_ ceiling: AppSettings.BoostCeiling) -> String {
        "\(Int((ceiling.limit * 100).rounded()))%"
    }

    var body: some View {
        Group {
            if isConfirming, ceiling.next != nil {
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
                    value > 1.001 || (isConfirming && ceiling.next != nil)
                        ? DesignTokens.Colors.accentPrimary.opacity(0.6)
                        : DesignTokens.Colors.glassRowBorder,
                    lineWidth: 0.5
                )
        )
    }

    /// Second step of unlocking: the user has pressed the lock and must confirm here.
    @ViewBuilder
    private var warning: some View {
        if let next = ceiling.next {
            HStack(spacing: DesignTokens.Spacing.sm) {
                Image(systemName: next == .nuclear ? "flame.fill" : "exclamationmark.triangle.fill")
                    .font(.system(size: 12))
                    .foregroundStyle(DesignTokens.Colors.accentPrimary)
                Text(next == .nuclear
                    ? "Nuclear: \(percent(next)) can blow speakers. Only when you must."
                    : "Above \(percent(ceiling)) can damage speakers and hearing.")
                    .font(.system(size: 11))
                    .foregroundStyle(DesignTokens.Colors.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                Spacer(minLength: 0)
                Button("Cancel") { isConfirming = false }
                    .controlSize(.small)
                Button("Allow \(percent(next))") {
                    onUnlock()
                    isConfirming = false
                }
                .controlSize(.small)
                .tint(DesignTokens.Colors.accentPrimary)
            }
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
            if let next = ceiling.next {
                Button(
                    next == .nuclear ? "Nuclear: allow \(percent(next))" : "Allow more than \(percent(ceiling))",
                    systemImage: next == .nuclear ? "flame.fill" : "lock.fill"
                ) { isConfirming = true }
                    .labelStyle(.iconOnly)
                    .buttonStyle(.plain)
                    .font(.system(size: 11))
                    .foregroundStyle(DesignTokens.Colors.interactiveDefault)
                    .help("Stops at \(percent(ceiling)). Click to allow up to \(percent(next)) until the app is quit.")
            }
        }
        .help("Makes every app louder. An app's own boost button adds to it, but the total never passes \(percent(ceiling)).")
    }
}
