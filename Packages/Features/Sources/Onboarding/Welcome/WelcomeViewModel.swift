//
//  WelcomeViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 0.1 Welcome: the root of the navigation stack.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class WelcomeViewModel {
    enum Event: Sendable, Equatable {
        /// The user starts onboarding.
        case started
    }

    let title = "The medication does the chemistry. We'll do the rest together."
    let note = "Coming here: an animated blister pack and a promise: a plan built around your medication and your day."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func start() {
        onEvent(.started)
    }
}
