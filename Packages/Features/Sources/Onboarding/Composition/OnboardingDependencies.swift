//
//  OnboardingDependencies.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

/// Everything the onboarding phase needs from outside.
///
/// Only values and protocols; the Composition Root provides concrete services through
/// `RootAssembly`. More dependencies (medication catalog, notification permission) will be
/// added here without changing `Root`.
public struct OnboardingDependencies: Sendable {
    public var clock: any Clock<Duration>
    /// How long the "Checking" screen lasts until the real lookup exists.
    public var checkingDuration: Duration

    public init(
        clock: any Clock<Duration> = ContinuousClock(),
        checkingDuration: Duration = .milliseconds(1200)
    ) {
        self.clock = clock
        self.checkingDuration = checkingDuration
    }
}
