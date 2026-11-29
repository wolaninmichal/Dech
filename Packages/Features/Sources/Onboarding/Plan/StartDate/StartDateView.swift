//
//  StartDateView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 3.1 Start date and quit day.
struct StartDateView: View {
    @State private var viewModel: StartDateViewModel

    init(viewModel: StartDateViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("Continue") { viewModel.confirm() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        StartDateView(viewModel: StartDateViewModel { _ in })
    }
}
