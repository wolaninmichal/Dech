//
//  MainFlow.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation
import Home
import Navigation
import Observation
import OSLog
import Settings

/// Navigation of the main phase (after onboarding).
///
/// Home, Plan and Settings are separate modules that do not know each other.
/// Their ViewModels report events through `send(_:)`, and the flow decides
/// what to open and how.
@MainActor
@Observable
final class MainFlow {
    /// Screens pushed onto the stack.
    enum Route: Hashable, Sendable {
        case plan
    }

    /// Screens presented as a sheet.
    enum Sheet: String, Identifiable, Sendable {
        case settings

        var id: String { rawValue }
    }

    /// The phase's requests to `RootViewModel`.
    enum Output: Sendable, Hashable {
        /// Onboarding again, for example to change the medication.
        case restartOnboardingRequested
    }

    /// The stack above the home screen, which is the root.
    var stack = RouteStack<Route>()
    var sheet: Sheet?
    /// `true` after sending `Output`; further events are then ignored.
    private(set) var isFinished = false

    private let onOutput: @MainActor (Output) -> Void

    private static let logger = Logger(subsystem: "Dech", category: "MainFlow")

    init(onOutput: @escaping @MainActor (Output) -> Void) {
        self.onOutput = onOutput
    }

    /// The flow's only input: an event from a screen.
    func send(_ event: Event) {
        guard !isFinished else {
            Self.logger.debug("Ignored: \(String(describing: event), privacy: .public)")
            return
        }
        Self.logger.debug("Event: \(String(describing: event), privacy: .public)")

        switch event {
        case .home(.planRequested):
            // The plan opens from the home screen, at most once.
            stack.push(.plan, from: nil)
        case .home(.settingsRequested):
            sheet = .settings
        case .settings(.closeRequested):
            sheet = nil
        case .settings(.resetOnboardingRequested):
            sheet = nil
            finish(.restartOnboardingRequested)
        }
    }

    private func finish(_ output: Output) {
        isFinished = true
        onOutput(output)
    }
}
