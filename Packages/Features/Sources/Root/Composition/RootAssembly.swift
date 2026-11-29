//
//  File.swift
//  Features
//
//  Created by Michał Wolanin on 23/11/2026.
//

import Onboarding

/// Composes the app's features from the services passed in by the Composition Root.
///
/// The app only sees the Root module, so the assemblies of individual phases are
/// created here. Each phase receives only the dependencies it needs.
public struct RootAssembly: Sendable {
    private let dependencies: AppDependencies

    public init(dependencies: AppDependencies) {
        self.dependencies = dependencies
    }

    @MainActor
    public func makeRootViewModel() -> RootViewModel {
        RootViewModel(
            launchState: dependencies.launchState,
            onboarding: OnboardingAssembly(
                dependencies: OnboardingDependencies(clock: dependencies.clock)
            ),
            main: MainAssembly()
        )
    }
}
