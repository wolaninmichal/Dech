//
//  OnboardingProgress.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

/// Progress shown above the screen: one segment per section.
struct OnboardingProgress: Sendable, Hashable {
    struct Segment: Sendable, Hashable, Identifiable {
        let section: OnboardingSection
        /// Segment fill from 0 to 1.
        let fraction: Double

        var id: OnboardingSection { section }
    }

    /// The section the user is in.
    let section: OnboardingSection
    let segments: [Segment]

    init(step: OnboardingStep) {
        // A transient screen counts together with the screen it came from.
        let counted = step.isTransient ? (step.previous ?? step) : step
        let current = counted.section

        section = current
        segments = OnboardingSection.allCases.map { item in
            if item.rawValue < current.rawValue {
                return Segment(section: item, fraction: 1)
            }
            if item.rawValue > current.rawValue {
                return Segment(section: item, fraction: 0)
            }
            let steps = item.steps.filter { !$0.isTransient }
            let position = (steps.firstIndex(of: counted) ?? 0) + 1
            return Segment(section: item, fraction: Double(position) / Double(max(steps.count, 1)))
        }
    }
}
