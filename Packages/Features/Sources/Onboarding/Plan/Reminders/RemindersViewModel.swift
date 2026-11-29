//
//  RemindersViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 3.3 Permission for reminders.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class RemindersViewModel {
    enum Event: Sendable, Equatable {
        /// The user wants reminders.
        case enabled
        /// The user postpones the decision.
        case skipped
    }

    let title = "Reminders"
    let note = "Coming here: a notification preview, followed by the system permission prompt."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func enable() {
        onEvent(.enabled)
    }

    func skip() {
        onEvent(.skipped)
    }
}
