//
//  PackPriceView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 2.2 Pack price and savings.
struct PackPriceView: View {
    @State private var viewModel: PackPriceViewModel

    init(viewModel: PackPriceViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("Continue") { viewModel.confirm() },
            secondary: ScreenAction("Skip") { viewModel.skip() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        PackPriceView(viewModel: PackPriceViewModel { _ in })
    }
}
