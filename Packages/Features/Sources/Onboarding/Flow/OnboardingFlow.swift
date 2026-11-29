//
//  OnboardingFlow.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation
import Navigation
import Observation
import OSLog

/// Navigation of the onboarding phase.
///
/// The only place that knows what comes after what. Screens report events through
/// `send(_:)`, and the flow changes the stack or ends the phase through `Output`.
/// The flow does not know SwiftUI, so every rule is covered by a test.
@MainActor
@Observable
public final class OnboardingFlow {
    /// How onboarding ended.
    ///
    /// There is a single ending, because a medication is mandatory. The type stays an enum,
    /// like `MainFlow.Output`: the phase contract is explicit, and the compiler points
    /// `RootViewModel` at any new ending.
    public enum Output: Sendable, Hashable {
        /// The user chose a medication, went through everything and signed the pact.
        case completed
    }

    /// The screen stack. The welcome screen is the root and is not on the stack.
    /// `NavigationStack` binds to `stack.routes`, so the back gesture shortens
    /// the stack without involving the flow.
    public var stack = RouteStack<OnboardingStep>()

    /// `true` once finished; further events are then ignored.
    public private(set) var isFinished = false

    private let onOutput: @MainActor (Output) -> Void

    private static let logger = Logger(subsystem: "Dech", category: "OnboardingFlow")

    init(onOutput: @escaping @MainActor (Output) -> Void) {
        self.onOutput = onOutput
    }

    /// The flow's only input: an event from a screen.
    ///
    /// An event from a screen that is not on top of the stack (a second tap,
    /// a screen being dismissed) is ignored.
    func send(_ event: Event) {
        guard !isFinished, stack.top == event.source else {
            Self.logger.debug("Ignored: \(String(describing: event), privacy: .public)")
            return
        }
        Self.logger.debug("Event: \(String(describing: event), privacy: .public)")

        switch event {
        // MARK: Welcome
        case .welcome(.started):
            if let first = OnboardingStep.ordered.first {
                stack.push(first, from: nil)
            }

        // MARK: Act I – Medication
        case .drugSearch(.drugSelected):
            advance(from: .drugSearch)
        case .checking(.finished):
            advance(from: .checking)
        case .verify(.confirmed):
            advance(from: .verify)
        case .verify(.wrongDrugReported):
            stack.pop(to: .drugSearch)
        case .blisterReveal(.confirmed):
            advance(from: .blisterReveal)

        // MARK: Act II – You
        case .cigarettes(.confirmed):
            advance(from: .cigarettes)
        case .packPrice(.confirmed), .packPrice(.skipped):
            advance(from: .packPrice)
        case .dayRhythm(.confirmed):
            advance(from: .dayRhythm)

        // MARK: Act III – Plan
        case .startDate(.confirmed):
            advance(from: .startDate)
        case .planPreview(.accepted):
            advance(from: .planPreview)
        case .planPreview(.changeHoursRequested):
            stack.pop(to: .dayRhythm)
        case .reminders(.enabled), .reminders(.skipped):
            advance(from: .reminders)
        case .pact(.signed):
            advance(from: .pact)
        }
    }

    /// The next step of the main path; after the last one, onboarding ends.
    private func advance(from step: OnboardingStep) {
        guard let next = step.next else {
            finish(.completed)
            return
        }
        if step.isTransient {
            // A transient screen gives way to the next one, so that "back" never returns to it.
            stack.replaceTop(step, with: next)
        } else {
            stack.push(next, from: step)
        }
    }

    private func finish(_ output: Output) {
        isFinished = true
        Self.logger.debug("Onboarding finished: \(String(describing: output), privacy: .public)")
        onOutput(output)
    }
}
