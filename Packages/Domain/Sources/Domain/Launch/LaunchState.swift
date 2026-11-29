//
//  LaunchState.swift
//  Domain
//
//  Created by Michał Wolanin on 23/11/2026.
//

import Foundation

public enum LaunchState: String, Sendable, Hashable, Codable, CaseIterable {
    // first setup or onboarding paused or ended
    case needsOnboarding
    // onboarding finished, user choose medicaments
    case inTreatment
}
