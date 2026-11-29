//
//  DefaultsValue+Builtins.swift
//  Persistence
//
//  Created by Michał Wolanin on 25/11/2026.
//

import Foundation

// MARK: - Types UserDefaults stores as they are

extension Bool: DefaultsValue {
    public func defaultsRepresentation() -> Any? { self }
    public init?(defaultsRepresentation object: Any) {
        guard let value = object as? Bool else { return nil }
        self = value
    }
}

extension Int: DefaultsValue {
    public func defaultsRepresentation() -> Any? { self }
    public init?(defaultsRepresentation object: Any) {
        guard let value = object as? Int else { return nil }
        self = value
    }
}

extension Double: DefaultsValue {
    public func defaultsRepresentation() -> Any? { self }
    public init?(defaultsRepresentation object: Any) {
        guard let value = object as? Double else { return nil }
        self = value
    }
}

extension String: DefaultsValue {
    public func defaultsRepresentation() -> Any? { self }
    public init?(defaultsRepresentation object: Any) {
        guard let value = object as? String else { return nil }
        self = value
    }
}

extension Data: DefaultsValue {
    public func defaultsRepresentation() -> Any? { self }
    public init?(defaultsRepresentation object: Any) {
        guard let value = object as? Data else { return nil }
        self = value
    }
}

extension Date: DefaultsValue {
    public func defaultsRepresentation() -> Any? { self }
    public init?(defaultsRepresentation object: Any) {
        guard let value = object as? Date else { return nil }
        self = value
    }
}

// MARK: - Types stored as text

extension URL: DefaultsValue {
    public func defaultsRepresentation() -> Any? { absoluteString }
    public init?(defaultsRepresentation object: Any) {
        guard let string = object as? String, let url = URL(string: string) else { return nil }
        self = url
    }
}

extension UUID: DefaultsValue {
    public func defaultsRepresentation() -> Any? { uuidString }
    public init?(defaultsRepresentation object: Any) {
        guard let string = object as? String, let uuid = UUID(uuidString: string) else { return nil }
        self = uuid
    }
}

// MARK: - Optional

/// `nil` removes the stored value. An optional key should therefore default to `nil`
/// (`DefaultsKey(_:)`); otherwise, after writing `nil`, reading returns the default value.
extension Optional: DefaultsValue where Wrapped: DefaultsValue {
    public func defaultsRepresentation() throws -> Any? {
        switch self {
        case .none: nil
        case .some(let wrapped): try wrapped.defaultsRepresentation()
        }
    }

    public init?(defaultsRepresentation object: Any) {
        guard let wrapped = Wrapped(defaultsRepresentation: object) else { return nil }
        self = .some(wrapped)
    }
}

// MARK: - Collections

/// An array is stored as an array of its elements' stored forms. If any element cannot
/// be read, reading the whole array fails and the default value is returned.
extension Array: DefaultsValue where Element: DefaultsValue {
    public func defaultsRepresentation() throws -> Any? {
        try map { element in
            guard let stored = try element.defaultsRepresentation() else {
                throw DefaultsEncodingError.nilInCollection
            }
            return stored
        }
    }

    public init?(defaultsRepresentation object: Any) {
        guard let objects = object as? [Any] else { return nil }
        var elements: [Element] = []
        elements.reserveCapacity(objects.count)
        for object in objects {
            guard let element = Element(defaultsRepresentation: object) else { return nil }
            elements.append(element)
        }
        self = elements
    }
}

/// A dictionary with string keys, because a property list accepts only those.
extension Dictionary: DefaultsValue where Key == String, Value: DefaultsValue {
    public func defaultsRepresentation() throws -> Any? {
        try mapValues { value in
            guard let stored = try value.defaultsRepresentation() else {
                throw DefaultsEncodingError.nilInCollection
            }
            return stored
        }
    }

    public init?(defaultsRepresentation object: Any) {
        guard let objects = object as? [String: Any] else { return nil }
        var values: [String: Value] = [:]
        values.reserveCapacity(objects.count)
        for (key, object) in objects {
            guard let value = Value(defaultsRepresentation: object) else { return nil }
            values[key] = value
        }
        self = values
    }
}
