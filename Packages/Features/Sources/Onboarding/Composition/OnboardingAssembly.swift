//
//  OnboardingAssembly.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

/// The module's public entry point: builds the onboarding phase from its dependencies.
///
/// Scopes:
/// - the assembly lives as long as the app,
/// - `OnboardingPhase` (the flow and the screen factory) is created on every entry into the phase,
/// - a ViewModel is created on every entry into a screen.
public struct OnboardingAssembly: Sendable {
    private let dependencies: OnboardingDependencies

    public init(dependencies: OnboardingDependencies) {
        self.dependencies = dependencies
    }

    /// A new phase with an empty stack.
    /// - Parameter onOutput: called once, when onboarding ends.
    @MainActor
    public func makePhase(onOutput: @escaping @MainActor (OnboardingFlow.Output) -> Void) -> OnboardingPhase {
        let flow = OnboardingFlow(onOutput: onOutput)
        let screens = OnboardingScreenFactory(flow: flow, dependencies: dependencies)
        return OnboardingPhase(flow: flow, screens: screens)
    }
}
