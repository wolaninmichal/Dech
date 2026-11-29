//
//  RemindersView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 3.3 Permission for reminders.
struct RemindersView: View {
    @State private var viewModel: RemindersViewModel

    init(viewModel: RemindersViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("Turn on reminders") { viewModel.enable() },
            secondary: ScreenAction("Not now") { viewModel.skip() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        RemindersView(viewModel: RemindersViewModel { _ in })
    }
}
