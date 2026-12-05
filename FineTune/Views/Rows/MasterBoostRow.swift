// FineTune/Views/Rows/MasterBoostRow.swift
import SwiftUI

/// One slider that makes every app louder at once, on top of each app's own volume and boost.
struct MasterBoostRow: View {
    @Binding var value: Double

    /// Height the row takes from the popup, so the scroll area can give it back.
    static var reservedHeight: CGFloat {
        DesignTokens.Dimensions.rowContentHeight + 8 + DesignTokens.Spacing.sm
    }

    private var range: ClosedRange<Double> {
        Double(AppSettings.masterBoostRange.lowerBound)...Double(AppSettings.masterBoostRange.upperBound)
    }

    var body: some View {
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
                    value > 1.001 ? DesignTokens.Colors.accentPrimary.opacity(0.6) : DesignTokens.Colors.glassRowBorder,
                    lineWidth: 0.5
                )
        )
        .help("Makes every app louder. Each app's own volume and boost still apply on top.")
    }
}
