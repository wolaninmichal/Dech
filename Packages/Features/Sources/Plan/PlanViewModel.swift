//
//  File.swift
//  Features
//
//  Created by Michał Wolanin on 28/11/2026.
//

import Observation

/// The treatment plan. Events arrive together with the schedule editor.
@MainActor
@Observable
public final class PlanViewModel {
    let title = "Your treatment"
    let note = "Coming here: the treatment timeline, a list of days and a schedule card with an editor."

    public init() {}
}
