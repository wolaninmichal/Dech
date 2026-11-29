//
//  PlanPreviewView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 3.2 Preview of the whole treatment.
struct PlanPreviewView: View {
    @State private var viewModel: PlanPreviewViewModel

    init(viewModel: PlanPreviewViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("Looks good") { viewModel.accept() },
            secondary: ScreenAction("Change times") { viewModel.changeHours() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        PlanPreviewView(viewModel: PlanPreviewViewModel { _ in })
    }
}
