//
//  DefaultsValue.swift
//  Persistence
//
//  Created by Michał Wolanin on 25/11/2026.
//

import Foundation

/// A type that can be stored in UserDefaults.
///
/// UserDefaults accepts only property list types: `Bool`, numbers, `String`,
/// `Data`, `Date`, and arrays and dictionaries of them. Every `DefaultsValue`
/// knows how to turn itself into such a form and how to come back from it.
///
/// Basic types, `Optional`, arrays and dictionaries are built in (`DefaultsValue+Builtins.swift`).
/// A custom type gets storage through one of these protocols:
/// - `DefaultsRawRepresentable`: enums, stored as the raw value,
/// - `DefaultsCodable`: structs, stored as JSON.
///
/// The storage format is a contract with previous app versions. Changing how a type
/// that already exists on users' devices is stored requires a migration.
public protocol DefaultsValue: Sendable {
    /// The form to write to UserDefaults; `nil` means "remove the value".
    func defaultsRepresentation() throws -> Any?

    /// Restores the value from its stored form; `nil` when the stored value does not match the type.
    init?(defaultsRepresentation: Any)
}

/// The value cannot be converted to a form UserDefaults accepts.
public enum DefaultsEncodingError: Error, Sendable, Equatable {
    /// An array or dictionary contains `nil`, which a property list cannot hold.
    case nilInCollection
}

// MARK: - Enums

/// Stored as the raw value, for example `"inTreatment"`.
///
/// The choice for enums: the stored value is readable, compatible with `@AppStorage`,
/// and does not change when cases are added to the enum.
///
/// ```swift
/// extension Theme: DefaultsRawRepresentable {}
/// ```
public protocol DefaultsRawRepresentable: DefaultsValue, RawRepresentable where RawValue: DefaultsValue {}

extension DefaultsRawRepresentable {
    public func defaultsRepresentation() throws -> Any? {
        try rawValue.defaultsRepresentation()
    }

    public init?(defaultsRepresentation object: Any) {
        guard let rawValue = RawValue(defaultsRepresentation: object) else { return nil }
        self.init(rawValue: rawValue)
    }
}

// MARK: - Structs

/// Stored as JSON (`Data`).
///
/// The choice for structs that group related settings: one struct under one key is
/// written as a whole and has a single place for migrations. Add new fields as optional
/// or with a default value in `init(from:)`, so that older stored values can still be read.
///
/// ```swift
/// struct AppPreferences: DefaultsCodable, Equatable {
///     var hapticsEnabled = true
/// }
/// ```
public protocol DefaultsCodable: DefaultsValue, Codable {}

extension DefaultsCodable {
    public func defaultsRepresentation() throws -> Any? {
        let encoder = JSONEncoder()
        // Stable key order: the same state produces the same bytes.
        encoder.outputFormatting = .sortedKeys
        return try encoder.encode(self)
    }

    public init?(defaultsRepresentation object: Any) {
        guard let data = object as? Data,
              let value = try? JSONDecoder().decode(Self.self, from: data)
        else { return nil }
        self = value
    }
}
