//
//  CigarettesViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 2.1 How much the user smokes.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class CigarettesViewModel {
    enum Event: Sendable, Equatable {
        /// The number of cigarettes was entered.
        case confirmed
    }

    let title = "How many cigarettes a day?"
    let note = "Coming here: a counter and packs filling up with cigarettes."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func confirm() {
        onEvent(.confirmed)
    }
}
