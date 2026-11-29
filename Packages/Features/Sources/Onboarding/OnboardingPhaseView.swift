//
//  OnboardingPhaseView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import Navigation
import SwiftUI

/// The onboarding phase: its own navigation stack layered onto `RootView`.
///
/// The view decides nothing. The stack comes from `OnboardingFlow`, screens are built by
/// `OnboardingScreenFactory`, and this view only adds shared chrome: the progress bar
/// and a hidden back button on transient screens.
public struct OnboardingPhaseView: View {
    @Bindable private var flow: OnboardingFlow
    private let screens: OnboardingScreenFactory

    public init(phase: OnboardingPhase) {
        _flow = Bindable(wrappedValue: phase.flow)
        screens = phase.screens
    }

    public var body: some View {
        NavigationStack(path: $flow.stack.routes) {
            screens.welcome()
                .navigationDestination(for: OnboardingStep.self) { step in
                    screens.screen(for: step)
                        .navigationBarTitleDisplayMode(.inline)
                        .navigationBarBackButtonHidden(step.isTransient)
                        .toolbar {
                            ToolbarItem(placement: .principal) {
                                OnboardingProgressHeader(progress: OnboardingProgress(step: step))
                            }
                        }
                }
        }
    }
}

#Preview {
    OnboardingPhaseView(
        phase: OnboardingAssembly(dependencies: OnboardingDependencies()).makePhase { _ in }
    )
}
