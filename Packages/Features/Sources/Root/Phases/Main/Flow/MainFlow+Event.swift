//
//  MainFLow+Event.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Home
import Settings

extension MainFlow {
    /// Events of all screens in the main phase.
    enum Event: Sendable, Equatable {
        case home(HomeViewModel.Event)
        case settings(SettingsViewModel.Event)
    }
}
