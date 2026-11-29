//
//  HomeViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 28/11/2026.
//

import Observation

/// The home screen.
///
/// It does not know Plan or Settings: it reports what the user did (`Event`),
/// and the main phase's navigation decides what opens next.
/// The user always has a medication here, because onboarding does not finish without one.
@MainActor
@Observable
public final class HomeViewModel {
    public enum Event: Sendable, Equatable {
        /// The user wants to see the treatment plan.
        case planRequested
        /// The user wants to open settings.
        case settingsRequested
    }

    let title = "Your first tablet?"
    let note = "Coming here: today's blister pack, a countdown to the next dose and the treatment timeline."

    private let onEvent: @MainActor (Event) -> Void

    public init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func openPlan() {
        onEvent(.planRequested)
    }

    func openSettings() {
        onEvent(.settingsRequested)
    }
}
