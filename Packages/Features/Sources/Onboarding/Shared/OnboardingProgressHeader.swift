//
//  OnboardingProgressHeader.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// The progress bar in the navigation bar: the section name and one segment per section.
struct OnboardingProgressHeader: View {
    let progress: OnboardingProgress

    var body: some View {
        VStack(spacing: DS.Spacing.xs) {
            Text(progress.section.label)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.secondary)
            HStack(spacing: DS.Spacing.xs) {
                ForEach(progress.segments) { segment in
                    ProgressView(value: segment.fraction)
                        .frame(width: 44)
                }
            }
        }
        .tint(DS.Colors.accent)
        .animation(.snappy, value: progress)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Progress")
        .accessibilityValue(progress.section.label)
    }
}
