//
//  SettingsViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 28/11/2026.
//

import Observation

/// Settings.
///
/// Reports what the user did (`Event`); closing the sheet and returning to onboarding
/// are handled by the main phase's navigation.
@MainActor
@Observable
public final class SettingsViewModel {
    public enum Event: Sendable, Equatable {
        /// The user closes settings.
        case closeRequested
        /// The user wants to go through onboarding again.
        case resetOnboardingRequested
    }

    let title = "Settings"
    let note = "Coming here: daily rhythm, notifications, medication and data."

    private let onEvent: @MainActor (Event) -> Void

    public init(onEvent: @escaping @MainActor (Event) -> Void) {
        self.onEvent = onEvent
    }

    func close() {
        onEvent(.closeRequested)
    }

    func resetOnboarding() {
        onEvent(.resetOnboardingRequested)
    }
}
