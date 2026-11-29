//
//  VerifyView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 1.3 Comparing the dosing schedule with the leaflet.
struct VerifyView: View {
    @State private var viewModel: VerifyViewModel

    init(viewModel: VerifyViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("Matches my leaflet") { viewModel.confirm() },
            secondary: ScreenAction("Wrong medication") { viewModel.reportWrongDrug() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        VerifyView(viewModel: VerifyViewModel { _ in })
    }
}
