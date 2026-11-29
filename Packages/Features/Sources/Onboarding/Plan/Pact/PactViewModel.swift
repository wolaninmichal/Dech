//
//  PactViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 3.4 Commitment and transition to the home screen.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class PactViewModel {
    enum Event: Sendable, Equatable {
        /// The pact was signed.
        case signed
    }

    let title = "A pact with yourself"
    let note = "Coming here: your treatment card and a press-and-hold signature."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func sign() {
        onEvent(.signed)
    }
}
