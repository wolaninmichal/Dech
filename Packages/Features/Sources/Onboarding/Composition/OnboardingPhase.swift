//
//  OnboardingPhase.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

/// One pass through onboarding, the objects that live as long as the phase.
///
/// Every entry into onboarding gets a new instance, so state from a previous
/// pass never leaks into the next one.
@MainActor
public final class OnboardingPhase {
    public let flow: OnboardingFlow
    let screens: OnboardingScreenFactory

    init(flow: OnboardingFlow, screens: OnboardingScreenFactory) {
        self.flow = flow
        self.screens = screens
    }
}
