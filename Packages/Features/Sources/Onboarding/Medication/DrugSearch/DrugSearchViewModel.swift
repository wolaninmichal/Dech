//
//  DrugSearchViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 1.1 Medication choice.
///
/// A mandatory step: the whole treatment is built on the chosen medication, so there is
/// no way out of this screen without one. Someone who does not have the medication yet
/// picks the one they plan to take and sets the treatment start later.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class DrugSearchViewModel {
    enum Event: Sendable, Equatable {
        /// The user chose a medication.
        case drugSelected
    }

    let title = "Which medication are you using to quit?"
    let note = "Coming here: a search of the medication catalog and an option for one that isn't listed. Don't have it yet? Choose the one you plan to take; you'll set the start date later."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func selectDrug() {
        onEvent(.drugSelected)
    }
}
