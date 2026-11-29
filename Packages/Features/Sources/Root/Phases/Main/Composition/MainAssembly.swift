//
//  MainAssembly.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

/// Builds the main phase. Dependencies will be added here together with the screens'
/// content (treatment, dose history), without changing `RootViewModel`.
struct MainAssembly: Sendable {
    /// A new phase with an empty stack and no sheet.
    /// - Parameter onOutput: called when the phase asks to move to another phase.
    @MainActor
    func makePhase(onOutput: @escaping @MainActor (MainFlow.Output) -> Void) -> MainPhase {
        let flow = MainFlow(onOutput: onOutput)
        return MainPhase(flow: flow, screens: MainScreenFactory(flow: flow))
    }
}
