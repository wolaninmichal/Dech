//
//  BlisterRevealViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 1.4 First look at the blister.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class BlisterRevealViewModel {
    enum Event: Sendable, Equatable {
        /// The user recognized their medication.
        case confirmed
    }

    let title = "This is your blister pack"
    let note = "Coming here: tablets dropping into their pockets, with an option to adjust how the tablet looks."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func confirm() {
        onEvent(.confirmed)
    }
}
