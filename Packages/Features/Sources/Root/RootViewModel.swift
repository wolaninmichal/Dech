//
//  RootViewModel.swift
//  Features
//
//  Created by Michał Wolanin on 23/11/2026.
//

import Domain
import Observation
import Onboarding

/// Decides which app phase is active and remembers it between launches.
///
/// It does not create flows itself: it receives phase assemblies from `RootAssembly`
/// and reacts to the active phase's `Output`.
@MainActor
@Observable
public final class RootViewModel {
    private(set) var phase: AppPhase = .launching

    /// The latest launch state save. Tests wait for it with `await`.
    /// It is not UI state, so it is not observed.
    @ObservationIgnored private(set) var pendingSave: Task<Void, Never>?

    @ObservationIgnored private var hasStarted = false

    private let launchState: any LaunchStateStore
    private let onboarding: OnboardingAssembly
    private let main: MainAssembly

    init(
        launchState: any LaunchStateStore,
        onboarding: OnboardingAssembly,
        main: MainAssembly
    ) {
        self.launchState = launchState
        self.onboarding = onboarding
        self.main = main
    }

    /// Loads the launch state and chooses the first phase. Runs only once,
    /// even when called again while loading.
    func start() async {
        guard !hasStarted else { return }
        hasStarted = true

        switch await launchState.load() {
        case .needsOnboarding:
            enterOnboarding()
        case .inTreatment:
            enterMain()
        }
    }

    // MARK: Phase transitions

    private func enterOnboarding() {
        phase = .onboarding(
            onboarding.makePhase { [weak self] output in
                self?.onboardingFinished(output)
            }
        )
    }

    private func enterMain() {
        phase = .main(
            main.makePhase { [weak self] output in
                self?.mainRequested(output)
            }
        )
    }

    private func onboardingFinished(_ output: OnboardingFlow.Output) {
        switch output {
        case .completed:
            save(.inTreatment)
            enterMain()
        }
    }

    private func mainRequested(_ output: MainFlow.Output) {
        switch output {
        case .restartOnboardingRequested:
            save(.needsOnboarding)
            enterOnboarding()
        }
    }

    /// Saves run in order: each waits for the previous one, so the last one wins.
    private func save(_ state: LaunchState) {
        let store = launchState
        let previous = pendingSave
        pendingSave = Task {
            await previous?.value
            await store.save(state)
        }
    }
}
