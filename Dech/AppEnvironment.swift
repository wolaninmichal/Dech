//
//  AppEnvironment.swift
//  Dech
//
//  Created by Michał Wolanin on 26/11/2026.
//

import Foundation

/// The backend environment a build talks to. The target decides it, not the code.
/// `Dech` is production and `Dech Dev` is development. Each target's xcconfig
/// (`Config/Dech.xcconfig`, `Config/DechDev.xcconfig`) sets `DECH_ENVIRONMENT` and
/// `DECH_API_BASE_URL`, the shared `Config/Info.plist` exposes them, and this type reads
/// them once at launch. Nothing else in the app asks which target it runs in: the
/// Composition Root passes these values on as plain dependencies.
struct AppEnvironment: Sendable, Equatable {
    enum Name: String, Sendable {
        case dev
        case prod
    }

    /// Info.plist keys filled in from the target's xcconfig.
    enum InfoKey {
        static let name = "DechEnvironment"
        static let apiBaseURL = "DechAPIBaseURL"
    }

    enum LoadingError: Error, Equatable {
        /// The key is missing, empty or was not expanded from the xcconfig.
        case missingValue(key: String)
        /// The key has a value this type does not accept.
        case invalidValue(key: String, value: String)
    }

    let name: Name
    /// Base address of the backend; only HTTPS is accepted.
    let apiBaseURL: URL

    /// Reads the environment from an Info.plist dictionary.
    init(
        infoDictionary: [String: Any]
    ) throws(LoadingError) {
        name = try Self.value(for: InfoKey.name, in: infoDictionary) { Name(rawValue: $0) }
        apiBaseURL = try Self.value(for: InfoKey.apiBaseURL, in: infoDictionary) { string in
            guard let url = URL(string: string), url.scheme == "https", url.host != nil else { return nil }
            return url
        }
    }

    /// The environment of the running build.
    ///
    /// A missing or invalid value means a broken build configuration, so the app stops
    /// at launch instead of quietly talking to the wrong server.
    static var current: AppEnvironment {
        do {
            return try AppEnvironment(infoDictionary: Bundle.main.infoDictionary ?? [:])
        } catch {
            preconditionFailure("Invalid build configuration (\(error)). Check Config/*.xcconfig and Config/Info.plist.")
        }
    }

    private static func value<Value>(
        for key: String,
        in infoDictionary: [String: Any],
        _ transform: (String) -> Value?
    ) throws(LoadingError) -> Value {
        // An undefined build setting expands to an empty string; "$(" means Info.plist was not preprocessed.
        guard let string = infoDictionary[key] as? String, !string.isEmpty, !string.hasPrefix("$(") else {
            throw .missingValue(key: key)
        }
        guard let value = transform(string) else {
            throw .invalidValue(key: key, value: string)
        }
        return value
    }
}
