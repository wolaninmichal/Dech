//
//  StartDateViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 3.1 Start date and quit day.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class StartDateViewModel {
    enum Event: Sendable, Equatable {
        /// The start date was chosen.
        case confirmed
    }

    let title = "When do you start?"
    let note = "Coming here: today, tomorrow, a date or “I'm already taking it”, plus your quit day within the leaflet's limit."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func confirm() {
        onEvent(.confirmed)
    }
}
