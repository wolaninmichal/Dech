//
//  MainPhaseView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Navigation
import SwiftUI

/// The main phase: its own navigation stack layered onto `RootView`.
///
/// The view decides nothing. The stack and the sheet come from `MainFlow`,
/// and screens are built by `MainScreenFactory`.
struct MainPhaseView: View {
    @Bindable private var flow: MainFlow
    private let screens: MainScreenFactory

    init(phase: MainPhase) {
        _flow = Bindable(wrappedValue: phase.flow)
        screens = phase.screens
    }

    var body: some View {
        NavigationStack(path: $flow.stack.routes) {
            screens.home()
                .navigationDestination(for: MainFlow.Route.self) { route in
                    screens.screen(for: route)
                }
        }
        .sheet(item: $flow.sheet) { sheet in
            NavigationStack {
                screens.screen(for: sheet)
            }
        }
    }
}
