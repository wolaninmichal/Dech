//
//  OnboardingStep.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

/// Onboarding screens after the welcome screen. The welcome screen is the root
/// of the navigation stack and has no step of its own.
///
/// The order of steps comes from the sections (`OnboardingSection.steps`), not from
/// the order of cases here. A test makes sure every case belongs to exactly one section.
public enum OnboardingStep: String, Sendable, Hashable, Codable, CaseIterable {
    // Act I – Medication
    case drugSearch
    case checking
    case verify
    case blisterReveal
    // Act II – You
    case cigarettes
    case packPrice
    case dayRhythm
    // Act III – Plan
    case startDate
    case planPreview
    case reminders
    case pact

    /// The main path: all steps of all sections in order.
    public static let ordered: [OnboardingStep] = OnboardingSection.allCases.flatMap(\.steps)

    public var section: OnboardingSection {
        OnboardingSection.allCases.first { $0.steps.contains(self) } ?? .medication
    }

    /// The next step of the main path; `nil` for the last one.
    var next: OnboardingStep? {
        let all = Self.ordered
        guard let index = all.firstIndex(of: self), index + 1 < all.count else { return nil }
        return all[index + 1]
    }

    /// The previous step of the main path; `nil` for the first one.
    var previous: OnboardingStep? {
        let all = Self.ordered
        guard let index = all.firstIndex(of: self), index > 0 else { return nil }
        return all[index - 1]
    }

    /// A transient screen: it leaves the stack when its work is done, cannot be returned to,
    /// and does not count in the progress bar.
    var isTransient: Bool { self == .checking }
}
