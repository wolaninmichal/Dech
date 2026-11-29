//
//  OnboardingScreenFactory.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation
import SwiftUI

/// Builds onboarding screens: creates the ViewModel and wires its events to the flow.
///
/// Pure wiring, no decisions: every branch forwards the screen's event to
/// `OnboardingFlow.send(_:)` unchanged. That keeps all navigation rules in one tested place.
@MainActor
struct OnboardingScreenFactory {
    let flow: OnboardingFlow
    let dependencies: OnboardingDependencies

    /// The root of the stack.
    func welcome() -> some View {
        WelcomeView(viewModel: WelcomeViewModel { flow.send(.welcome($0)) })
    }

    @ViewBuilder
    func screen(for step: OnboardingStep) -> some View {
        switch step {
        // MARK: Act I – Medication
        case .drugSearch:
            DrugSearchView(viewModel: DrugSearchViewModel { flow.send(.drugSearch($0)) })
        case .checking:
            CheckingView(
                viewModel: CheckingViewModel(
                    clock: dependencies.clock,
                    duration: dependencies.checkingDuration
                ) { flow.send(.checking($0)) }
            )
        case .verify:
            VerifyView(viewModel: VerifyViewModel { flow.send(.verify($0)) })
        case .blisterReveal:
            BlisterRevealView(viewModel: BlisterRevealViewModel { flow.send(.blisterReveal($0)) })

        // MARK: Act II – You
        case .cigarettes:
            CigarettesView(viewModel: CigarettesViewModel { flow.send(.cigarettes($0)) })
        case .packPrice:
            PackPriceView(viewModel: PackPriceViewModel { flow.send(.packPrice($0)) })
        case .dayRhythm:
            DayRhythmView(viewModel: DayRhythmViewModel { flow.send(.dayRhythm($0)) })

        // MARK: Act III – Plan
        case .startDate:
            StartDateView(viewModel: StartDateViewModel { flow.send(.startDate($0)) })
        case .planPreview:
            PlanPreviewView(viewModel: PlanPreviewViewModel { flow.send(.planPreview($0)) })
        case .reminders:
            RemindersView(viewModel: RemindersViewModel { flow.send(.reminders($0)) })
        case .pact:
            PactView(viewModel: PactViewModel { flow.send(.pact($0)) })
        }
    }
}
