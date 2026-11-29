//
//  CheckingViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation
import Observation

/// 1.2 Medication check: a transient screen without buttons.
///
/// Holds the screen's state and reports what happened (`Event`).
/// It does not know where the event leads: `OnboardingFlow` decides that.
@MainActor
@Observable
final class CheckingViewModel {
    enum Event: Sendable, Equatable {
        /// The check is finished.
        case finished
    }

    let title = "Checking the catalog…"
    let note = "Coming here: the checking steps, one after another. The screen moves on by itself."

    private(set) var isWorking = false

    private let clock: any Clock<Duration>
    private let duration: Duration
    private let onEvent: @MainActor (Event) -> Void

    init(
        clock: any Clock<Duration>,
        duration: Duration,
        onEvent: @escaping @MainActor (Event) -> Void
    ) {
        self.clock = clock
        self.duration = duration
        self.onEvent = onEvent
    }

    /// Performs the check and reports when it is done. Cancelling the task
    /// (for example, leaving the screen) stops the work without reporting.
    func run() async {
        isWorking = true
        defer { isWorking = false }

        try? await clock.sleep(for: duration)
        guard !Task.isCancelled else { return }
        onEvent(.finished)
    }
}
