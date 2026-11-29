//
//  PlanPreviewViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 3.2 Preview of the whole treatment.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class PlanPreviewViewModel {
    enum Event: Sendable, Equatable {
        /// The plan was accepted.
        case accepted
        /// The user wants to adjust the daily rhythm.
        case changeHoursRequested
    }

    let title = "Your plan"
    let note = "Coming here: the treatment timeline, first-day dose times and milestones."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func accept() {
        onEvent(.accepted)
    }

    func changeHours() {
        onEvent(.changeHoursRequested)
    }
}
