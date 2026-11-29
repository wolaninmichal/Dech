//
//  DayRhythmViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 2.3 Waking up and going to sleep.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class DayRhythmViewModel {
    enum Event: Sendable, Equatable {
        /// The daily rhythm is set.
        case confirmed
    }

    let title = "Your day"
    let note = "Coming here: wake-up time and bedtime, a preview of dose times, weekends and the “I'm up” mode."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func confirm() {
        onEvent(.confirmed)
    }
}
