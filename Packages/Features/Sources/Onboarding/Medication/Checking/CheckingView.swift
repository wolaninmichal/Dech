//
//  CheckingView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 1.2 Medication check: a transient screen without buttons.
struct CheckingView: View {
    @State private var viewModel: CheckingViewModel

    init(viewModel: CheckingViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(title: viewModel.title, subtitle: viewModel.note) {
            if viewModel.isWorking {
                ProgressView()
            }
            ComingSoonBadge()
        }
        // The task lives as long as the screen: leaving it cancels the check.
        .task { await viewModel.run() }
    }
}

#Preview {
    NavigationStack {
        CheckingView(
            viewModel: CheckingViewModel(clock: ContinuousClock(), duration: .seconds(2)) { _ in }
        )
    }
}
