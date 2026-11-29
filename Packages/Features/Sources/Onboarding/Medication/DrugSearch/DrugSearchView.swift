//
//  DrugSearchView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 1.1 Medication choice.
struct DrugSearchView: View {
    @State private var viewModel: DrugSearchViewModel

    init(viewModel: DrugSearchViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScreenLayout(
            title: viewModel.title,
            subtitle: viewModel.note,
            primary: ScreenAction("Choose medication") { viewModel.selectDrug() }
        ) {
            ComingSoonBadge()
        }
    }
}

#Preview {
    NavigationStack {
        DrugSearchView(viewModel: DrugSearchViewModel { _ in })
    }
}
