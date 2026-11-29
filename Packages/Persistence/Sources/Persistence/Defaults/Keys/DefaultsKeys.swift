//
//  DefaultsKeys.swift
//  Persistence
//
//  Created by Michał Wolanin on 25/11/2026.
//

import Domain

/// Names of all the app's UserDefaults keys, in one place.
///
/// - The compiler rejects two identical values, so keys cannot collide.
/// - The name is part of the storage format: renaming a key that already exists on
///   users' devices requires a migration.
/// - A test checks that every name follows `DefaultsKey.isValidName(_:)`.
///
/// A new key takes two steps: a case here and a `DefaultsKey` constant below,
/// in the section of its area.
enum DefaultsKeyName: String, CaseIterable, Sendable {
    case launchState
}

extension DefaultsKey {
    /// An app key: the name comes only from the registry.
    init(_ name: DefaultsKeyName, default defaultValue: Value) {
        self.init(name.rawValue, default: defaultValue)
    }
}

extension DefaultsKey where Value: ExpressibleByNilLiteral {
    /// An app key for an optional value, `nil` by default.
    init(_ name: DefaultsKeyName) {
        self.init(name.rawValue)
    }
}

// MARK: - App launch

extension DefaultsKey where Value == LaunchState {
    /// Where the app starts after launch.
    ///
    /// Stored as the raw value (`"needsOnboarding"`, `"inTreatment"`) under the name
    /// `"launchState"`, the same format since the first version. A test makes sure
    /// it does not change.
    static let launchState = DefaultsKey(.launchState, default: .needsOnboarding)
}

extension LaunchState: DefaultsRawRepresentable {}
