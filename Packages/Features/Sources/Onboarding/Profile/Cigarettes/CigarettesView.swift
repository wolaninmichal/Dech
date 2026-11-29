//
//  CigarettesView.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import DesignSystem
import SwiftUI

/// 2.1 How much the user smokes.
struct CigarettesView: View {
    @State private var viewModel: CigarettesViewModel

    init(viewModel: CigarettesViewModel) {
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
        CigarettesView(viewModel: CigarettesViewModel { _ in })
    }
}
