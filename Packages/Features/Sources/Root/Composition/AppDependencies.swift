//
//  File.swift
//  Features
//
//  Created by Michał Wolanin on 23/11/2026.
//

import Domain
import Foundation

public struct AppDependencies: Sendable {
    public var launchState: any LaunchStateStore
    public var clock: any Clock<Duration>
    
    public init(
        launchState: any LaunchStateStore,
        clock: any Clock<Duration> = ContinuousClock()
    ) {
        self.launchState = launchState
        self.clock = clock
    }
}
