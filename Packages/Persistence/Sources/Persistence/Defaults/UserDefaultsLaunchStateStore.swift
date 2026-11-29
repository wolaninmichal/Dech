//
//  UserDefaultsLaunchStateStore.swift
//  Persistence
//
//  Created by Michał Wolanin on 25/11/2026.
//

import Domain

/// Launch state in UserDefaults, through the shared `DefaultsStore`.
///
/// The adapter is the only place that knows the `.launchState` key. The rest of
/// the app only sees the `LaunchStateStore` protocol from `Domain`.
///
/// A struct is enough, no actor needed: every operation is a single read or a single
/// write, and `DefaultsStore` is thread-safe. An actor becomes necessary only for
/// a read-modify-write operation.
public struct UserDefaultsLaunchStateStore: LaunchStateStore {
    private let store: DefaultsStore

    public init(store: DefaultsStore) {
        self.store = store
    }

    /// No stored value, or a value this app version does not recognize,
    /// means starting with onboarding (the key's default value).
    public func load() async -> LaunchState {
        store[.launchState]
    }

    public func save(_ state: LaunchState) async {
        store[.launchState] = state
    }
}
