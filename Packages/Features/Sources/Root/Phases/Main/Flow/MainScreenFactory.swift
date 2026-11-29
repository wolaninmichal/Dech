//
//  MainScreenFactory.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Home
import Plan
import Settings
import SwiftUI

/// Builds the main phase's screens: creates the ViewModel and wires its events to the flow.
/// Pure wiring, no decisions.
@MainActor
struct MainScreenFactory {
    let flow: MainFlow

    /// The root of the stack.
    func home() -> some View {
        HomeView(viewModel: HomeViewModel { flow.send(.home($0)) })
    }

    @ViewBuilder
    func screen(for route: MainFlow.Route) -> some View {
        switch route {
        case .plan:
            PlanView(viewModel: PlanViewModel())
        }
    }

    @ViewBuilder
    func screen(for sheet: MainFlow.Sheet) -> some View {
        switch sheet {
        case .settings:
            SettingsView(viewModel: SettingsViewModel { flow.send(.settings($0)) })
        }
    }
}
