//
//  CompositionRoot.swift
//  Dech
//
//  Created by Michał Wolanin on 23/11/2026.
//

import Foundation
import OSLog
import Persistence
import Root

/// The only place in the app that knows concrete service implementations.
///
/// Creates app-scoped services and passes them on as protocols from `Domain`.
/// Nothing outside this type calls service initializers; everything else
/// receives its dependencies through `init`.
///
/// Both app targets (`Dech` and `Dech Dev`) compile this same file. What differs between
/// them arrives as `AppEnvironment`, a plain value, so no code branches on the target.
@MainActor
struct CompositionRoot {
    /// How the app was launched; independent of the environment.
    enum LaunchMode {
        /// A regular launch.
        case regular
        /// UI tests: every launch starts from a clean state.
        case uiTests

        /// Selected by the `-ui-testing` launch argument.
        static var current: LaunchMode {
            ProcessInfo.processInfo.arguments.contains("-ui-testing") ? .uiTests : .regular
        }
    }

    private let dependencies: AppDependencies

    private static let logger = Logger(subsystem: "Dech", category: "CompositionRoot")

    init(environment: AppEnvironment, launchMode: LaunchMode) {
        Self.logger.info(
            "Environment: \(environment.name.rawValue, privacy: .public), API: \(environment.apiBaseURL.absoluteString, privacy: .public)"
        )

        // One UserDefaults store for the whole app; every adapter receives it through `init`.
        // Dech and Dech Dev have different bundle identifiers, so their data never mixes.
        let defaults = Self.makeDefaults(for: launchMode)

        dependencies = AppDependencies(
            launchState: UserDefaultsLaunchStateStore(store: defaults),
            clock: ContinuousClock()
        )
        // The network client arrives here later, built from `environment.apiBaseURL`.
    }

    func makeRootViewModel() -> RootViewModel {
        RootAssembly(dependencies: dependencies).makeRootViewModel()
    }

    // MARK: Services

    private static func makeDefaults(for launchMode: LaunchMode) -> DefaultsStore {
        switch launchMode {
        case .regular:
            return DefaultsStore()
        case .uiTests:
            // A separate suite cleared on every launch: UI tests start from scratch
            // and never touch data from regular use of the app.
            guard let store = DefaultsStore(suiteName: "dech.ui-tests") else {
                preconditionFailure("Could not create the settings suite for UI tests.")
            }
            store.removeAll()
            return store
        }
    }
}
