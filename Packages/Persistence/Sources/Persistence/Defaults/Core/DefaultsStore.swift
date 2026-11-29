//
//  DefaultsStore.swift
//  Persistence
//
//  Created by Michał Wolanin on 25/11/2026.
//

import Foundation
import OSLog

/// Typed access to a single UserDefaults suite.
///
/// - Reading always returns a value: a missing or unreadable stored value means
///   the key's default value. An unreadable value is logged and left in place,
///   because a newer app version may have written it.
/// - Writing `nil` for an optional key removes the value.
/// - One instance per suite, created in the Composition Root and passed to adapters
///   through `init`. There is deliberately no `shared`: the store is a dependency like any other.
///
/// Single reads and writes are safe from multiple threads. A read, modify and write
/// (for example `store[.counter] += 1`) is not one atomic operation. When several
/// places change the same key, an adapter that is an actor serializes the changes.
public final class DefaultsStore: @unchecked Sendable {
    // @unchecked Sendable: UserDefaults is thread-safe (Apple documentation) and is
    // not Sendable only because its subclasses are not guaranteed to be.
    // The store creates its own UserDefaults instance and never accepts one from outside,
    // so a subclass can never get here. Apart from it, the store has no mutable state.
    private let defaults: UserDefaults

    /// Name of the custom suite; `nil` for the app's standard suite.
    public let suiteName: String?

    private static let logger = Logger(subsystem: "Dech", category: "DefaultsStore")

    /// The app's standard suite.
    public init() {
        defaults = .standard
        suiteName = nil
    }

    /// A custom suite, for example for tests or an App Group.
    ///
    /// `nil` for names UserDefaults does not allow: the app's bundle identifier
    /// and the global domain.
    public init?(suiteName: String) {
        guard suiteName != Bundle.main.bundleIdentifier,
              suiteName != UserDefaults.globalDomain,
              let defaults = UserDefaults(suiteName: suiteName)
        else { return nil }

        self.defaults = defaults
        self.suiteName = suiteName
    }

    // MARK: Reading and writing

    /// Short access: `store[.launchState]`, `store[.launchState] = .inTreatment`.
    ///
    /// When a value cannot be written, the previous value stays and the error is logged.
    /// To handle the error yourself, use `set(_:for:)`.
    public subscript<Value>(key: DefaultsKey<Value>) -> Value {
        get { value(for: key) }
        set {
            do {
                try set(newValue, for: key)
            } catch {
                Self.logger.error(
                    "Could not write key \(key.name, privacy: .public): \(String(describing: error), privacy: .public)"
                )
            }
        }
    }

    /// The stored value or the key's default value.
    public func value<Value>(for key: DefaultsKey<Value>) -> Value {
        guard let stored = defaults.object(forKey: key.name) else {
            return key.defaultValue
        }
        guard let value = Value(defaultsRepresentation: stored) else {
            Self.logger.error("Unreadable value for key \(key.name, privacy: .public); using the default value.")
            return key.defaultValue
        }
        return value
    }

    /// Writes the value; `nil` for an optional key removes the stored value.
    ///
    /// - Throws: when the value cannot be converted to a form UserDefaults accepts.
    ///   The previous value then stays unchanged.
    public func set<Value>(_ value: Value, for key: DefaultsKey<Value>) throws {
        guard let stored = try value.defaultsRepresentation() else {
            defaults.removeObject(forKey: key.name)
            return
        }
        defaults.set(stored, forKey: key.name)
    }

    /// Removes the stored value; the next read returns the default value.
    public func reset<Value>(_ key: DefaultsKey<Value>) {
        defaults.removeObject(forKey: key.name)
    }

    /// Whether the key has a stored value. The default value does not count.
    public func hasStoredValue<Value>(for key: DefaultsKey<Value>) -> Bool {
        defaults.object(forKey: key.name) != nil
    }

    // MARK: Suite

    /// Clears the whole custom suite, for example before UI tests or after a test.
    ///
    /// Does not clear the standard suite, because it also holds entries written by
    /// the system and libraries. There, remove individual keys with `reset(_:)`.
    public func removeAll() {
        guard let suiteName else {
            assertionFailure("removeAll() works only for a custom settings suite.")
            return
        }
        defaults.removePersistentDomain(forName: suiteName)
    }
}
