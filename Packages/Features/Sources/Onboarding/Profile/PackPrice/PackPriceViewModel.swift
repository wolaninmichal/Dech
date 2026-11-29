//
//  PackPriceViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 2.2 Pack price and savings.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class PackPriceViewModel {
    enum Event: Sendable, Equatable {
        /// The price was entered.
        case confirmed
        /// The user does not provide a price.
        case skipped
    }

    let title = "How much is a pack?"
    let note = "Coming here: the price and your savings, calculated live."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func confirm() {
        onEvent(.confirmed)
    }

    func skip() {
        onEvent(.skipped)
    }
}
