//
//  PlanView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// The treatment plan.
public struct PlanView: View {
    @State private var viewModel: PlanViewModel

    public init(viewModel: PlanViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    public var body: some View {
        ScreenLayout(title: viewModel.title, subtitle: viewModel.note) {
            ComingSoonBadge()
        }
        .navigationTitle("Plan")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PlanView(viewModel: PlanViewModel())
    }
}
