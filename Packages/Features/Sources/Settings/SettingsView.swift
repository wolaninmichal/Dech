//
//  SettingsView.swift
//  Features
//
//  Created by Michał Wolanin on 28/11/2026.
//

import DesignSystem
import SwiftUI

/// Settings.
public struct SettingsView: View {
    @State private var viewModel: SettingsViewModel

    public init(viewModel: SettingsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    public var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            secondary: ScreenAction("Restart onboarding") { viewModel.resetOnboarding() }
        ) {
            ComingSoonBadge()
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Done") { viewModel.close() }
            }
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView(viewModel: SettingsViewModel { _ in })
    }
}
