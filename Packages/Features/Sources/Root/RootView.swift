//
//  RootView.swift
//  Features
//
//  Created by Michał Wolanin on 23/11/2026.
//

import DesignSystem
import Onboarding
import SwiftUI

/// The only root of the interface. It shows nothing but a background itself:
/// it layers the active phase's view on top, and the phase layers its screens.
///
/// ```
/// RootView
/// └── phase (exactly one at a time)
///     ├── LaunchPhaseView
///     ├── OnboardingPhaseView   → onboarding screen stack
///     └── MainPhaseView         → home screen, Plan, Settings
/// ```
public struct RootView: View {
    private let viewModel: RootViewModel

    public init(viewModel: RootViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()

            phaseLayer
        }
        .animation(.default, value: viewModel.phase.kind)
        .tint(DS.Colors.accent)
        .task { await viewModel.start() }
    }

    @ViewBuilder
    private var phaseLayer: some View {
        switch viewModel.phase {
        case .launching:
            LaunchPhaseView()
                .transition(.opacity)
        case .onboarding(let phase):
            OnboardingPhaseView(phase: phase)
                // A new entry into the phase is a new navigation stack, not an update of the old one.
                .id(ObjectIdentifier(phase))
                .transition(.opacity)
        case .main(let phase):
            MainPhaseView(phase: phase)
                .id(ObjectIdentifier(phase))
                .transition(.opacity)
        }
    }
}
