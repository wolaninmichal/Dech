//
//  MainPhase.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

@MainActor
final class MainPhase {
    let flow: MainFlow
    let screens: MainScreenFactory

    init(
        flow: MainFlow, screens: MainScreenFactory
    ) {
        self.flow = flow
        self.screens = screens
    }
}
