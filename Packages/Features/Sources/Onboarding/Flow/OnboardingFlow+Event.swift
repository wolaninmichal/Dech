//
//  OnboardingFlow+Event.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

extension OnboardingFlow {
    /// Events of all screens in the phase.
    ///
    /// Each case carries the event of its screen's ViewModel, so a new button is a new case
    /// in the screen's `Event`, and the compiler points at `send(_:)`, which must handle it.
    enum Event: Sendable, Equatable {
        case welcome(WelcomeViewModel.Event)
        case drugSearch(DrugSearchViewModel.Event)
        case checking(CheckingViewModel.Event)
        case verify(VerifyViewModel.Event)
        case blisterReveal(BlisterRevealViewModel.Event)
        case cigarettes(CigarettesViewModel.Event)
        case packPrice(PackPriceViewModel.Event)
        case dayRhythm(DayRhythmViewModel.Event)
        case startDate(StartDateViewModel.Event)
        case planPreview(PlanPreviewViewModel.Event)
        case reminders(RemindersViewModel.Event)
        case pact(PactViewModel.Event)

        /// The screen the event came from; `nil` for the welcome screen, which is the stack's root.
        var source: OnboardingStep? {
            switch self {
            case .welcome: nil
            case .drugSearch: .drugSearch
            case .checking: .checking
            case .verify: .verify
            case .blisterReveal: .blisterReveal
            case .cigarettes: .cigarettes
            case .packPrice: .packPrice
            case .dayRhythm: .dayRhythm
            case .startDate: .startDate
            case .planPreview: .planPreview
            case .reminders: .reminders
            case .pact: .pact
            }
        }
    }
}
