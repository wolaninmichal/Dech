//
//  WelcomeView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 0.1 Welcome: the root of the navigation stack.
struct WelcomeView: View {
    @State private var viewModel: WelcomeViewModel

    init(viewModel: WelcomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("Get started") { viewModel.start() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        WelcomeView(viewModel: WelcomeViewModel { _ in })
    }
}
