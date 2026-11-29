//
//  LaunchStateStore.swift
//  Domain
//
//  Created by Michał Wolanin on 23/11/2026.
//

import Foundation

public protocol LaunchStateStore: Sendable {
    func load() async -> LaunchState
    func save(_ state: LaunchState) async
}
