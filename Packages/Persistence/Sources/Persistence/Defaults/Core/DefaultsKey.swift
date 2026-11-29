//
//  File.swift
//  Persistence
//
//  Created by Michał Wolanin on 25/11/2026.
//

/// A typed UserDefaults key: name, value type and default value.
///
/// Reading through a key always returns a value: when nothing is stored or the stored
/// value cannot be read, `defaultValue` is returned. The default value is never written
/// to UserDefaults, so the key is its single source of truth.
///
/// App keys are declared in the registry (`DefaultsKeys.swift`) as constants in an
/// extension constrained to the value type, which enables the short `store[.key]` syntax:
///
/// ```swift
/// extension DefaultsKey where Value == Bool {
///     static let hapticsEnabled = DefaultsKey(.hapticsEnabled, default: true)
/// }
/// ```
public struct DefaultsKey<Value: DefaultsValue>: Sendable {
    /// Name in UserDefaults. Part of the storage format: changing it requires a migration.
    public let name: String
    public let defaultValue: Value

    /// - Parameter name: ASCII, no dot and no leading `@`
    ///   (with a dot, KVO observation stops working, which `@AppStorage` relies on, among others).
    public init(_ name: String, default defaultValue: Value) {
        assert(Self.isValidName(name), "Invalid UserDefaults key name: \(name)")
        self.name = name
        self.defaultValue = defaultValue
    }

    /// Key naming rules, also checked by a test for the whole registry.
    /// to remove
    public static func isValidName(_ name: String) -> Bool {
        !name.isEmpty
            && !name.hasPrefix("@")
            && name.unicodeScalars.allSatisfy { $0.isASCII && $0 != "." }
    }
}

extension DefaultsKey where Value: ExpressibleByNilLiteral {
    /// A key for an optional value: `nil` by default, and writing `nil` removes the value.
    public init(_ name: String) {
        self.init(name, default: nil)
    }
}
