//
//  OnboardingSection.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

/// Onboarding sections in the order the user sees them.
///
/// A section is the unit of extension: it has its own folder of screens, its own segment
/// of the progress bar and a list of steps. A new screen is added to its section's `steps`;
/// a new section is a new case here and a new folder.
public enum OnboardingSection: Int, Sendable, Hashable, CaseIterable {
    /// Act I: which medication and how to take it.
    case medication
    /// Act II: the user's smoking and daily rhythm.
    case profile
    /// Act III: treatment plan, reminders, commitment.
    case plan

    public var title: String {
        switch self {
        case .medication: "Medication"
        case .profile: "You"
        case .plan: "Plan"
        }
    }

    /// Steps of the section in display order.
    public var steps: [OnboardingStep] {
        switch self {
        case .medication: [.drugSearch, .checking, .verify, .blisterReveal]
        case .profile: [.cigarettes, .packPrice, .dayRhythm]
        case .plan: [.startDate, .planPreview, .reminders, .pact]
        }
    }

    /// For example "Act I · Medication".
    public var label: String {
        let numerals = ["I", "II", "III"]
        return "Act \(numerals[rawValue]) · \(title)"
    }
}
