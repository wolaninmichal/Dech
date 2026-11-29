//
//  DayRhythmView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 2.3 Waking up and going to sleep.
struct DayRhythmView: View {
    @State private var viewModel: DayRhythmViewModel

    init(viewModel: DayRhythmViewModel) {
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
        DayRhythmView(viewModel: DayRhythmViewModel { _ in })
    }
}
