//
//  AppPhase.swift
//  Features
//
//  Created by Michał Wolanin on 25/11/2026.
//

import Onboarding

/// The app phase. Exactly one is active at a time, and it is the one layered onto `RootView`.
///
/// Each phase carries the objects of its scope (flow, screen factory), created anew on every
/// entry. A new phase (for example a lock screen or a forced update) is a new case here and
/// a new view in `RootView`.
enum AppPhase {
    /// Launch: reading where to start.
    case launching
    case onboarding(OnboardingPhase)
    case main(MainPhase)

    /// The kind of phase without its objects; for comparisons and transition animations.
    enum Kind: Sendable, Hashable {
        case launching
        case onboarding
        case main
    }

    var kind: Kind {
        switch self {
        case .launching: .launching
        case .onboarding: .onboarding
        case .main: .main
        }
    }
}
