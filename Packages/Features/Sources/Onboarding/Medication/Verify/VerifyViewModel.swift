//
//  VerifyViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Observation

/// 1.3 Comparing the dosing schedule with the leaflet.
///
/// Holds the screen's state and reports what the user did (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class VerifyViewModel {
    enum Event: Sendable, Equatable {
        /// The schedule matches the leaflet.
        case confirmed
        /// This is not the right medication.
        case wrongDrugReported
    }

    let title = "Compare with your leaflet"
    let note = "Coming here: the stage table, the source and “Something doesn't match” with four paths."

    private let onEvent: @MainActor (Event) -> Void

    init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func confirm() {
        onEvent(.confirmed)
    }

    func reportWrongDrug() {
        onEvent(.wrongDrugReported)
    }
}
