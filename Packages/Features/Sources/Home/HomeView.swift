//
//  HomeView.swift
//  Features
//
//  Created by Michał Wolanin on 28/11/2026.
//

import DesignSystem
import SwiftUI

/// The home screen.
public struct HomeView: View {
    @State private var viewModel: HomeViewModel

    public init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    public var body: some View {
        ScreenLayout(title: viewModel.title, subtitle: viewModel.note) {
            ComingSoonBadge()
        }
        .navigationTitle("Dech")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button("Plan", systemImage: "calendar") { viewModel.openPlan() }
                Button("Settings", systemImage: "gearshape") { viewModel.openSettings() }
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView(viewModel: HomeViewModel { _ in })
    }
}
